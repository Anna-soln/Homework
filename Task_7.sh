#!/bin/bash

#Task 7

echo "Введите число: "
read -r count
echo "Обратный отсчёт начался: "
echo ""
for i in $(seq "$count" -1 0); do
  if [ "$count" -ge 0 ]; then
    printf  '%*s\n' "$i" '' | tr ' ' '*'
    sleep 0.4
  else
    exit 1
  fi
done
echo "Поехали!"
