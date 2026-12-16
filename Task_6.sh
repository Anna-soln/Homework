#!/bin/bash

#Task 6
#Список хостов
hosts=("8.8.8.8" "1.1.1.1" "ya.ru" "google.com" "no-such-host.local")

#Счётчики успешного и неуспешного пинга
ok=0
fail=0
#Пинг каждого хоста из спсика
for h in "${hosts[@]}"; do
    if ping -c 1 -W 2 "$h" > /dev/null 2>&1; then
        echo "[ OK ] $h"
        ok=$((ok + 1))
    else
        echo "[FAIL] $h"
        fail=$((fail + 1))
    fi
done

echo "Доступно: $ok, недоступно: $fail"
