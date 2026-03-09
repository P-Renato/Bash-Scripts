#!/bin/bash

for cups in {1..10};
do
  echo "Hey, you've had $cups cups of coffee today."
done

for x in google.com facebook.com networkchuck.com;
do
  if ping -q -c 2 -w 1 $x > /dev/null; then
  echo "$x is up"
  else 
  echo "$x is down"
  fi
done
