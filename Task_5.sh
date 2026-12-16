#!/bin/bash

#Task5

#в переменную читаем значение из командной строки( имя файла)
file_tab="$1"

#Проверяем существует ли файл
if [ ! -f "$file_tab" ]; then
  echo "Ошибка: файл не найден"
  exit 1
fi

#Проверяем, что файл не пустой
if [ ! -s "$file_tab" ]; then
  echo "Ошибка. Файл пустой"
  exit 2
fi

while IFS= read -r line || [ -n "$line" ]; do
  IFS=',' read -r student predmet mark_1 <<< "$line"
  [[ "$mark_1" =~ ^[0-9]+$ ]] || continue
  if [[ "$mark_1" -ge 3 ]]; then
   printf '%s\t%s\t%d\n' "$student" "$predmet" "$mark_1"
  fi
done < "$file_tab" | sort -t$'\t' -k1,1 -k3,3nr
