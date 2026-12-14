Сборка образа

docker build -t hw_sber:1.0 ../docker


Развёртывание

kubectl apply -f conf.yml
kubectl apply -f nginx.yml
kubectl apply -f postgres.yml



Удаление ресурсов

kubectl delete -f nginx.yml
kubectl delete -f conf.yml
kubectl delete -f postgres.yml

