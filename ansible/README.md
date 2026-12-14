Запуск контейнеров

docker compose up -d --build

Подключение к master

docker compose exec master bash


Запуск плейбуков

export ANSIBLE_HOST_KEY_CHECKING=False
ansible-playbook -i inventory.ini nginx.yml
ansible-playbook -i inventory.ini conf.yml
exit
