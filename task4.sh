#!/bin/bash
# Задание 4: Синхронизация Git-репозитория

current_datetime=$(date "+%Y-%m-%d %H:%M:%S")
log_file="git-sync.log"

echo "[$current_datetime] Текущая директория: $(pwd)" >> "$log_file"

# Проверяем, являемся ли мы в git-репозитории
if [ -d ".git" ]; then
    echo "[$current_datetime] Это Git-репозиторий. Получаем информацию..." >> "$log_file"
    
    # Получаем информацию о последнем коммите
    last_commit=$(git log -1 --pretty=format:"Автор: %an | Дата: %ad | Сообщение: %s" --date=local 2>/dev/null)
    
    if [ $? -eq 0 ]; then
        echo "[$current_datetime] $last_commit" >> "$log_file"
        echo "Последний коммит: $last_commit"
    else
        echo "[$current_datetime] Нет коммитов в репозитории" >> "$log_file"
        echo "В репозитории нет коммитов"
    fi
else
    echo "[$current_datetime] Это не Git-репозиторий" >> "$log_file"
    echo "Текущая директория не является Git-репозиторием"
fi

echo "Информация записана в $log_file"
