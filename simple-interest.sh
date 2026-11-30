#!/usr/bin/env bash

read -r -p "Capital (monto inicial): " capital
read -r -p "Tasa de interes anual (%): " rate
read -r -p "Periodo de tiempo (anios): " time

# Simple interest = capital * rate * time / 100.
awk -v capital="$capital" -v rate="$rate" -v time="$time" 'BEGIN {
    interest = capital * rate * time / 100
    printf "Interés simple: %.2f\n", interest
    printf "Monto total: %.2f\n", capital + interest
}'
