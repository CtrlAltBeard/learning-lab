#bin/bash

echo "Welcome tarnished. Please select your starting class:
1 - Prisoner
2 - Prophet
3 - Samurai
4 - Rogue
5 - Warrior"

read class

case $class in 

	1)
		type="Prisoner"
		hp=10
		attack=20
		defense=15
		magic=5
		;;
	2)
		type="Prophet"
		hp=15
		attack=15
		defense=15
		magic=20
		;;
	3)
		type="Samurai"
		hp=15
		attack=25
		defense=15
		magic=5
		;;
	4)
		type="Rogue"
		hp=20
		attack=15
		defense=25
		magic=15
		;;
	5)
		type="Warrior"
		hp=30
		attack=30
		defense=20
		magic=0
		;;
esac

echo "You have chosen the $type class. Your HP is $hp, your attack is $attack, you have $defense defense and $magic magic." 

sleep 2

#first beast battle

beast=$(( $RANDOM % 2))

echo "Your first beast approaches. Prepare to battle. Pick a number between 0-1 (0/1)"

read tarnished

if [[ $beast == $tarnished && 47 > 23 ]]; then 
	echo "Beast VANQUISHED!! Congrats fellow tarnished!"
else
	echo "YOU DIED"
	exit 1
fi

sleep 3

#boss battle

beast=$(( $RANDOM % 10))

echo "Boss battle. Margrit approaches. Prepare to battle. Pick a number between 0-9 (0/9)"

read tarnished

if [[ $beast == $tarnished || $tarnished == "coffee" ]]; then
	if [[ $USER == "player" ]]; then
		echo "Beast vanquished!"
	fi
elif [[ $USER == "rival" ]]; then
	echo "Hey rival always wins. You vanquished the beast"
else
	echo "YOU DIED"
	exit 1
fi
