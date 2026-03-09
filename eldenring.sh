#!/bin/bash

echo "Welcome tarnished. Plese select your starting class:
1 - Samurai
2 - Prisoner
3 - Prophet"

read class

case $class in

	1)
		type="Samurai"
		hp=10
		attack=20
		;;
	2)
		type="Prisoner"
		hp=20
		attack=4
		;;
	3)
		type="Prophet"
		hp=30
		attack=4
		;;
esac

echo "You have chosen the $type class. Your HP s $hp and your Attack is $attack."

echo "Hey, do you like bashing? (y/n)"

read firstReply

if [[ $firstReply == "y" ]]; then
	echo "Amazing!"
else 
	echo "What a pity!"
fi

sleep 1


#First beast battle

beast=$(( $RANDOM % 2 ))

echo "Your first beast approaches. Prepare to battle. Pick a number between 0-1. (0/1)"

read tarnished

if [[ $beast == $tarnished ]]; then
	echo "Beast VANQUISHED!! Congrats!"
else
	echo "You died"
	exit 1
fi

#Second beast battle

margit=$(( $RANDOM % 10 ))

echo "Your second beast comes. Prepare to fight. Pick a number between 1-10 (1-10)"

read tarnished

if [[ $beast == $tarnished || $tarnished == "alight" ]]; then
        echo "Beast VANQUISHED!! Congrats!"
elif [[ $USER == "dci-student" ]]; then 
        echo "Hey! You always win!"
else
        echo "You died"
        exit 1
fi
