#!/bin/bash

# Задание 2: Проверка доступности веб-сервиса
URL="https://google.com"
current_date=$(date +%Y-%m-%d)
current_datetime=$(date "+%Y-%m-%d %H:%M:%S")
log_file="errors-$current_date.log"

echo "Проверяем доступность $URL ..."
http_status=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$http_status" -eq 200 ]; then
    echo "$current_datetime - URL: $URL - OK (HTTP $http_status)"
else
    error_message="$current_datetime - URL: $URL - FAIL (HTTP $http_status)"
    echo "$error_message"
    echo "$error_message" >> "$log_file"
fi

