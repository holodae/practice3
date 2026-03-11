#!/bin/bash
# Задание 6: Скачивание файла

# URL по умолчанию (тестовый файл с jsonplaceholder)
DEFAULT_URL="https://jsonplaceholder.typicode.com/posts/1"
URL="${1:-$DEFAULT_URL}"

current_datetime=$(date "+%Y-%m-%d-%H-%M-%S")
filename="downloaded-file-$current_datetime.json"
log_file="download-errors.log"

echo "Скачиваю $URL ..."

# Скачиваем файл и проверяем статус
http_status=$(curl -s -o "$filename" -w "%{http_code}" -L "$URL")

if [ "$http_status" -eq 200 ]; then
    # Проверяем, что файл не пустой
    if [ -s "$filename" ]; then
        echo "✅ Файл успешно загружен: $filename"
        echo "Размер файла: $(du -h "$filename" | cut -f1)"
        echo "Первые 5 строк файла:"
        echo "------------------------"
        head -5 "$filename"
        echo "------------------------"
    else
        echo "❌ Файл пустой"
        rm -f "$filename"
    fi
else
    error_msg="[$current_datetime] Ошибка загрузки $URL: HTTP $http_status"
    echo "❌ $error_msg"
    echo "$error_msg" >> "$log_file"
    rm -f "$filename"
fi
