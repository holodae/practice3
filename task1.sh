#!/bin/bash
# Задание 1: Список файлов с датой

current_date=$(date +%Y-%m-%d)
filename="files-$current_date.txt"

echo "Список файлов в текущей директории на $current_date:" > "$filename"
echo "----------------------------------------" >> "$filename"

# Выводим список файлов (вместо Docker-контейнеров)
ls -la >> "$filename"

echo "Результат сохранен в файл: $filename"


