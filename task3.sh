#!/bin/bash
# Задание 3: Анализ размера файлов в текущей директории

current_date=$(date +%Y-%m-%d)
filename="file-sizes-$current_date.txt"

echo "Анализ размера файлов в директории $(pwd) на $current_date" > "$filename"
echo "=========================================" >> "$filename"

# Получаем список файлов с размером (вместо Docker-образов)
ls -lh | grep -v "^d" >> "$filename"

echo -e "\nСортировка по размеру (самые большие):" >> "$filename"
ls -lS | grep -v "^d" | head -5 >> "$filename"

# Находим самый большой файл
echo -e "\n🔴 САМЫЙ БОЛЬШОЙ ФАЙЛ:" >> "$filename"
ls -lS | grep -v "^d" | head -1 >> "$filename"

echo "Результат сохранен в $filename"

