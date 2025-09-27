#! /bin/bash


#buildando o kube-news na versão v1
docker build -t schinaid/kube-news:v1 -f src/Dockerfile src/

#subindo para o dockerhub
#docker push schinaid/kube-news:v1

#criando a rede de acesso da aplicação kube_news_net
docker network create kube_news_net

#criando o volume docker volume 
docker volume create kube_news_vol

#subindo o container do postgres como banco de dados
docker container run -d -p 5432:5432 --name kube_news_db -e POSTGRES_PASSWORD=Pg123 -e POSTGRES_USER=kubenews -e POSTGRES_DB=kubenews --network kube_news_net --mount type=volume,source=kube_news_vol,target=/var/lib/postgresql/data postgres:12.17

#subindo o container kube-news que está no dockerhub
docker container run -d -p 7171:8080 -e DB_DATABASE=kubenews -e DB_USERNAME=kubenews -e DB_PASSWORD=Pg123 -e DB_HOST=kube_news_db --network kube_news_net schinaid/kube-news:v1
