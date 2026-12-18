set -eu
kind create cluster --config kind.yml --name lab --wait 120s
kubectl config use-context kind-lab
kubectl wait --for=condition=Ready nodes --all --timeout=120s
tmp=$(mktemp -d)
trap 'rm -f "$tmp/tls.key" "$tmp/tls.crt"; rmdir "$tmp"' EXIT
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=nginx-https \
  -addext "subjectAltName=DNS:nginx-https" -keyout "$tmp/tls.key" -out "$tmp/tls.crt"
kubectl create secret tls nginx-tls --cert="$tmp/tls.crt" --key="$tmp/tls.key"
kubectl create configmap ca --from-file="$tmp/tls.crt"
kubectl apply -f nginx.yml
kubectl rollout status deployment/nginx --timeout=180s
kubectl run check --image=curlimages/curl:8.12.1 --restart=Never \
  --overrides='{"spec":{"volumes":[{"name":"ca","configMap":{"name":"ca"}}],"containers":[{"name":"check","image":"curlimages/curl:8.12.1","command":["sleep","300"],"volumeMounts":[{"name":"ca","mountPath":"/ca"}]}]}}'
kubectl wait --for=condition=Ready pod/check --timeout=120s
{
  echo '# Проверка nginx'
  echo
  echo '~~~'
  kubectl get nodes
  kubectl get deploy,svc
  kubectl get pods -l app=nginx -o wide
  kubectl exec check -- curl -fsS --retry 4 -w 'HTTP %{http_code}\n' http://nginx-http
  kubectl exec check -- curl -fsS --retry 4 --cacert /ca/tls.crt -o /dev/null -w 'HTTPS %{http_code}\n' https://nginx-https
  echo '~~~'
} > report.md
cat report.md
grep -q 'Welcome to nginx' report.md
grep -q 'HTTPS 200' report.md
kubectl delete pod check --wait=false
