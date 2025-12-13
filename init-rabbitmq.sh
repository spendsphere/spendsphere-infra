#!/bin/bash
set -e

# Создаем пользователя для воркеров (rmuser)
rabbitmqctl add_user rmuser rmpassword || true
rabbitmqctl set_user_tags rmuser administrator
rabbitmqctl set_permissions -p / rmuser ".*" ".*" ".*"

# Создаем очереди, если их нет
rabbitmqadmin -u rmuser -p rmpassword declare queue name=advice_tasks durable=true
rabbitmqadmin -u rmuser -p rmpassword declare queue name=advice_results durable=true
rabbitmqadmin -u rmuser -p rmpassword declare queue name=ocr_tasks durable=true
rabbitmqadmin -u rmuser -p rmpassword declare queue name=ocr_results durable=true
