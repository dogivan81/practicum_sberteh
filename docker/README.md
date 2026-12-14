Сборка образа

docker build -t hw_sber:1.0 .

Запуск

docker compose -f docker_compose.yml up -d --build

Проверка

docker compose -f docker_compose.yml ps
curl -i localhost:8080/health

