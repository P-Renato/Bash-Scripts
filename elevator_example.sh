#!/bin/bash

echo "Welcome to my 5 stars Hotel"
sleep 1
echo "Going up"
sleep 1

for x in {1..16};
do 
  if [[ $x == 13 ]]; then
    continue
  fi
  echo "Floor $x"
  sleep 1
done
