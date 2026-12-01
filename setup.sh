git pull origin master;
docker stop pw_front pw_back mongo_spirits;
docker rm pw_front;
docker build -t pw_front .;
docker run --network=pw_network -itd --restart unless-stopped -v /etc/localtime:/etc/localtime --name pw_front pw_front:latest;
docker container prune -f
docker image prune -f
docker builder prune -a
docker start mongo_spirits pw_back pw_front