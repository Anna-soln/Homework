#!/bin/bash
#Task 1
#в переменную читаем значение из командной строки( имя файла)
file_form="$1"

#Проверяем существует ли файл
if [ ! -f "$file_form" ]; then
  echo "Ошибка: файл не найден"
fi

#Проверяем формат файла
#Используем case, т.к. даны два условия
case "$file_form" in
  *.csv) del=',' ;;
  *.tsv) del=$'\t' ;;
  *) echo "Ошибка.Файл не соответсвует ни CSV, ни TSV - форматам"; exit 1 ;;
esac

#Проверяем, что файл не пустой
if [ ! -s "$file_form" ]; then
  echo "Ошибка. Файл пустой"
  exit 1
fi

cat "$1"

#Читаем файл построчно и сравниваем количесвто столбцов в строке
etalon1=0
line_num=0
bad=0
while IFS= read -r line || [ -n "$line" ];do
  line_num=$((line_num + 1))
  del_count=0
  tmp="${line//$del/}"
  del_count=$(( ${#line} - ${#tmp} ))
  etalon1=$((del_count+1))
#если строка первая, тогда в etalon записываем значение etalon1
  if [[ "$line_num" -eq 1 ]]; then
    etalon=$etalon1
   echo "Ожидаемое число столбцов в каждой строке: " $etalon
  elif [ "$etalon1" -ne "$etalon" ]; then
   echo "Файл некорректен. Строка" $line_num "содержит" $etalon1 "столбцов, ожидалось" $etalon
   bad=1
  fi
#условие, что файл закончился
done < "$file_form"
if  [ "$bad" -eq 0 ]; then
  echo "Файл корректен.Файл содержит" $line_num "строк и" $etalon "столбцов"
else
  echo "Файл не корректен.Число столбцов в строках разное"
fi
echo "Проверка завершена."
