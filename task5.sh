#!/bin/bash
# Задание 5: Проверка статуса процесса (для Git Bash на Windows)

# Проверяем, передан ли параметр
if [ $# -eq 0 ]; then
    echo "Ошибка: укажите название процесса"
    echo "Использование: $0 <process_name>"
    echo "Пример: $0 bash"
    exit 1
fi

PROCESS_NAME="$1"
current_date=$(date +%Y-%m-%d)
log_file="process-status-$current_date.log"
current_datetime=$(date "+%Y-%m-%d %H:%M:%S")

# Альтернативный способ проверки процесса без pgrep
if ps aux | grep -v grep | grep -q "$PROCESS_NAME"; then
    # Процесс запущен, получаем информацию
    process_info=$(ps aux | grep -v grep | grep "$PROCESS_NAME" | head -1)
    pid=$(echo "$process_info" | awk '{print $2}')
    
    echo "[$current_datetime] Процесс '$PROCESS_NAME' запущен. PID: $pid" >> "$log_file"
    echo "✅ Процесс '$PROCESS_NAME' работает (PID: $pid)"
    echo "Информация: $process_info"
else
    echo "[$current_datetime] Процесс '$PROCESS_NAME' не запущен" >> "$log_file"
    echo "❌ Процесс '$PROCESS_NAME' не запущен"
    
    # Спрашиваем, хотите ли запустить
    read -p "Запустить процесс? (y/n): " answer
    if [ "$answer" == "y" ] || [ "$answer" == "Y" ]; then
        echo "Попытка запуска $PROCESS_NAME..."
        
        # Пробуем запустить процесс в зависимости от имени
        case "$PROCESS_NAME" in
            "bash")
                bash &
                echo "Запущен новый экземпляр bash в фоне"
                ;;
            "nano")
                echo "Запустите nano вручную командой: nano"
                ;;
            "notepad")
                notepad.exe &
                echo "Запущен notepad"
                ;;
            *)
                echo "Для запуска '$PROCESS_NAME' используйте соответствующую команду вручную"
                ;;
        esac
    fi
fi
