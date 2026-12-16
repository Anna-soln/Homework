#!/bin/bash

#Task4

#Проверяем что программа работает без ошибок и случайных значений
set -euo pipefail
export LC_ALL=C

if (( $# != 0 )); then
    printf 'Использование: bash %s\n' "$0" >&2
    exit 1
fi

#сохраняем путь до файла со скриптом
script_path=${BASH_SOURCE[0]}
#Начальная директория
directory=.
# Проверяем существуют ли поддиректории и удаляем все части пути с предыдущим символом /
if [[ "$script_path" == */* ]]; then
   directory=${script_path%/*}
fi

#Сохраняем в переменную абсолютный путь к информации в исследуемой дирректории
directory=$(cd -- "$directory" && pwd)

#Получаем список с информацией о файлах в директории
#Для удобства убираем скрытые символы, цветовые коды и время создания файла
listing=$(ls -lAnb --block-size=1 --time-style=+ --color=never -- "$directory")

# с помощью grep выбираем только обычные файлы из полученного списка
files=$(printf '%s\n' "$listing" | grep '^-' || [[ $? == 1 ]])

#Счётчики для интересующей нас директории. Общий объём файлов и их число.
declare -A counts=()
total_files=0
total_size=0

# с помощью цикла анализируем список, пропускаем пустые записи, если список файлов пуст
while read -r permissions links owner group size name; do
    [[ -n "$permissions" ]] || continue
    extension=${name#.}
    type='[без расширения]'
#если название файла срдержит точку, то отрезаем всё до точки, оставляя только формат.
#Проверка, что имя файла не заканчивается точкой
    if [[ "$extension" == *.* && "$extension" != *. ]]; then
#Удаление одной точки в начале имени, чтобы формат читался однозначно.
        extension=${extension##*.}
#Задаём нужный (нижий) регистр и добавляем точку для формата txt
        type=".${extension,,}"
    fi
#счётчики для каждого txt файла и общего числа файлов и их размера
    counts["$type"]=$(( ${counts["$type"]:-0} + 1 ))
    total_files=$((total_files + 1))
    total_size=$((total_size + size))
done <<< "$files"

#Вывод информации по каждому типу файла
printf 'Количество файлов по типам:\n'
for type in "${!counts[@]}"; do
    printf '%s: %d\n' "$type" "${counts["$type"]}"
done
#Вывод общей информации по всем файлам директории
printf 'Всего файлов: %d\n' "$total_files"
printf 'Общий размер: %d байт\n' "$total_size"
