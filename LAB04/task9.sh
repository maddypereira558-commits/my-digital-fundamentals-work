#!/bin/bash
if [ -f "$1" ]; then
    grep -o "$2" "$1" | wc -l
else
    echo "Файл не существует"
fi
