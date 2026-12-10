#!/bin/bash
if [ -f "$1" ]; then
    wc -l < "$1"
else
    echo "Файл не существует"
fi
