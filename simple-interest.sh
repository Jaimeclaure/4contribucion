#!/usr/bin/env bash

read -r -p "Capital: " capital
read -r -p "Tasa de interés (%): " rate
read -r -p "Período de tiempo (años): " time

awk -v capital="$capital" -v rate="$rate" -v time="$time" 'BEGIN {
    interest = capital * rate * time / 100
    printf "Interés simple: %.2f\n", interest
    printf "Monto total: %.2f\n", capital + interest
}'
