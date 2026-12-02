#!bin/bash

echo "What is your name?"
read name
echo "How old are you?"
read age

name=$name
age=$age

echo "Hello, $name, you are $age years old"

sleep 2

echo "Calculating when you will become a billionaire"

sleep 2

echo "Calculating"
sleep 1
echo ".........."
sleep 1
echo "**........."
sleep 1
echo "****......"
sleep 1
echo "******...."
sleep 1
echo "********.."
sleep 1
echo "**********"

getrich=$((($RANDOM % 15) +$age))

echo "$name, you will become a billionaire when you are $getrich years old!"
