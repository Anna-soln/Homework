#!/bin/bash

#Task3
if [ -e "$file_1" ]; then
    echo "Использование: $0 <файл.txt>"
    exit 1
fi

#Проверка существует ли файл
if [ ! -f "$file_1" ]; then
    echo "Ошибка: файл не найден: $file_1"
    exit 1
fi
#Проверка что файл не пустой
if [ ! -s "$file" ]; then
    echo "Ошибка: файл пустой"
    exit 1
fi

tr -cs '[:alpha:]' '\n' < "$file" \
    | tr '[:upper:]' '[:lower:]' \
    | grep -v '^$' \
    | sort \
    | uniq -c \
    | sort -rn \
    | head -n 10
