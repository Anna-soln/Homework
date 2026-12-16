#!/bin/bash
#Task 2
#Существует ли файл или директория
if [ ! -e "$TARGET" ]; then
  echo "Ошибка: не существует: $TARGET"
  exit 2
fi

data=17.10.2026
#Условия на директорию или файл
if [ -d "$TARGET" ]; then
  echo "Это директория. Вложения: "
  ls -l "$TARGET"
  for f in "$TARGET"/*.txt; do
   [ -f "$f" ] || continue
   echo "Это .txt файл"
   copy_file="${f%.txt}_${data}.txt"
   cp -- "$f" "$copy_file"
   echo "  -> копия: $copy_file"
  done
  echo "Результаты изменений: "
  ls -l "$TARGET"
else
  echo "Ошибка:это не дериктория."
fi
