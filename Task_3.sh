#!/bin/bash
#Task3
echo "Введите три значения или слова: "
read -r -a parametrs_enter
if [[ ${#parametrs_enter[@]} -ne 3 ]]; then
 echo "Error"
else
 echo "Start analysis"
fi
