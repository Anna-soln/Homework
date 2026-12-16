#!/bin/bash
#Task2
echo "Путь до файла: "
read file_path
echo "Исходный формат: "
read base_format
echo "Желаемый формат"
read result_format
if [ $base_format == ".txt" ] || [ $base_format == ".pdf" ] || [ $base_format == ".doc" ]; then
 echo ${file_path//$base_format/$result_format}
else
 echo "Введённый Вами формат не поддерживается"
 echo "Поддерживаемые файлы: .txt, .pdf и .doc"
fi
