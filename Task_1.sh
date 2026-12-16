#!/bin/bash
#Task 1
echo "Введите параметр -u или -l: "
read par
echo "Введите слово:"
read word
if [[ $par == "-u"* ]]; then
 echo "Регистр верхний:" ${word^^}
elif [[ $par == "-l"* ]]; then
 echo "Регистр нижний:" ${word,,}
elif [ $par != "-u"* ] || [ $par != "-l" ]; then
 echo "Данный формат не поддерживается"
fi
