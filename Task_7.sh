#!/bin/bash

#Task7

#Проверка того, что аргумент передан
if [ $# -ne 1 ]; then
  echo "Ошибка: укажите путь"
  exit 1
fi

TARGET="$1"

#Существует ли файл или директория
if [ ! -e "$TARGET" ]; then
  echo "Ошибка: не существует: $TARGET"
  exit 2
fi

#Условия на директорию или файл
if [ -d "$TARGET" ]; then
  echo "Это директория. Вложения: "
  ls -l "$TARGET"
else
  echo "Файл. Информация о файле"
  ls -l "$TARGET"
  echo "Число строк: $(wc -l < "$TARGET")"
fi
