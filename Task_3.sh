#!/bin/bash
#Task 3

df -h
echo '------------------------------------'
#Выводим только заданные столбцы и скрываем шапочку(заголовки) столбцов
#Убираем % и меняем dev на device.
#При этом фооматирование будетв ыполнятся для всех столбцов.
#но оидн будет выбиваться из списка из-за изменения длины слова dev
Result= df -h | awk 'NR>1 {printf "%-25s %s\n", $1, $5}' | sed 's/dev/device/g; s/%//g'
IFS=$'\n'
for line in Result;do
  printf ' "%s\n", "$line" ' | awk '$2+0>80 {printf  "Warning: system overload", $1,$2}'
done
