#!/bin/bash
#Task6

#проверяем передан ли аргумент(путь до файла и файл)
if [ $# -ne 1 ]; then
  echo "Ошибка, файл не найден.Укажите путь до файла"
  exit 1
fi

FILE_first="$1"
param="$2"

if [ ! -f "$FILE_first" ]; then
  echo "Ошибка: файл не существует"

elif [ "$param" != "rat" ] || [ "$param" != "mouse" ] ||\
  [ "$param" != "human" ] || [ "$param" != "fly" ]; then
  echo "Ошибка: Организм не поддерживается."
  echo "Поддерживаемые организмы: human, rat, mouse, fly"

else
echo "Обрабатываю $FILE_first"
