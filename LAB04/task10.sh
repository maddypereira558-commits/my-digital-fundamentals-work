#!/bin/bash
age=$1
child_age=$2
pension_age=$3
if (( age < child_age )); then
    echo "Ребёнок"
elif (( age > pension_age )); then
    echo "Пенсионер"
else
    echo "Взрослый"
fi
