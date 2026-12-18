# Проверка nginx

~~~
NAME                STATUS   ROLES           AGE   VERSION
lab-control-plane   Ready    control-plane   34s   v1.32.2
lab-worker          Ready    <none>          24s   v1.32.2
lab-worker2         Ready    <none>          24s   v1.32.2
NAME                    READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/nginx   6/6     6            6           8s

NAME                  TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)   AGE
service/kubernetes    ClusterIP   10.96.0.1       <none>        443/TCP   33s
service/nginx-http    ClusterIP   10.96.66.68     <none>        80/TCP    8s
service/nginx-https   ClusterIP   10.96.194.226   <none>        443/TCP   8s
NAME                     READY   STATUS    RESTARTS   AGE   IP           NODE          NOMINATED NODE   READINESS GATES
nginx-689954b9c4-5hf96   1/1     Running   0          8s    10.244.2.4   lab-worker    <none>           <none>
nginx-689954b9c4-5wdhq   1/1     Running   0          8s    10.244.1.4   lab-worker2   <none>           <none>
nginx-689954b9c4-fbvdt   1/1     Running   0          8s    10.244.1.2   lab-worker2   <none>           <none>
nginx-689954b9c4-gjvxl   1/1     Running   0          8s    10.244.2.2   lab-worker    <none>           <none>
nginx-689954b9c4-gk75c   1/1     Running   0          8s    10.244.2.3   lab-worker    <none>           <none>
nginx-689954b9c4-j4wxl   1/1     Running   0          8s    10.244.1.3   lab-worker2   <none>           <none>
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
HTTP 200
HTTPS 200
~~~
