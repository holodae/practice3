#!/bin/bash
# Задание 7: Удаление старых файлов (вместо Docker-контейнеров)

current_date=$(date +%Y-%m-%d)
current_datetime=$(date "+%Y-%m-%d %H:%M:%S")
log_file="cleanup-$current_date.log"

echo "[$current_datetime] Поиск старых лог-файлов..." | tee -a "$log_file"

# Находим все .log и .txt файлы старше 7 дней (для демо используем 0 минут)
# В реальности замените -mmin +0 на -mtime +7
old_files=$(find . -name "*.log" -o -name "*.txt" -mmin +0 -type f 2>/dev/null | grep -v "^\./$")

if [ -z "$old_files" ]; then
    echo "Старых файлов не найдено" | tee -a "$log_file"
else
    echo "Найденные старые файлы:" | tee -a "$log_file"
    echo "$old_files" | tee -a "$log_file"
    
    # Подсчитываем количество
    file_count=$(echo "$old_files" | wc -l)
    echo "Всего найдено: $file_count файлов" | tee -a "$log_file"
    
    # Спрашиваем подтверждение
    echo ""
    read -p "Удалить эти файлы? (y/n): " confirm
    
    if [ "$confirm" == "y" ] || [ "$confirm" == "Y" ]; then
        echo "$old_files" | while read file; do
            rm -v "$file" >> "$log_file" 2>&1
            echo "Удален: $file"
        done
        echo "[$current_datetime] Файлы удалены" >> "$log_file"
        echo "✅ Файлы удалены"
    else
        echo "Операция отменена" | tee -a "$log_file"
    fi
fi

echo ""
echo "Лог операции сохранен в $log_file"
