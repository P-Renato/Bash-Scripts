#!/bin/bash

function problem1 {
  echo "Copying the first column from intro_survey.csv into candies.txt"
  rm candies.txt
  java ParseColumn 1 < intro_survey.csv > candies.txt
  echo '-----------------------------------------'
  echo ""
}
problem1
function problem2 {
  echo "Printing all the chocolate words within the file, case insensitive"
  grep -i 'chocolate' candies.txt
  echo ""
  echo "---------------------------------------------------------"
}
problem2
function problem3 {
  echo "Printing 10 lines WITHOUT chocolate within the file, case insensitive"
  tail -n +2 candies.txt | grep -vi 'chocolate' | head -10
  echo '-------------------------------------------------'
  echo ""
}
sleep 1
problem3

function problem4 {
  echo "Copying intro_survey.csv into intro_survey_no_header.csv WITHOUT the header"
  rm intro_survey_no_header.csv
  tail -n +2 intro_survey.csv > intro_survey_no_header.csv
  echo '--------------------------------------------'
  echo ""
}
sleep 1
problem4

function problem5 {
  echo "Printing the last answer given to 'What is your favorite dinner?'"
  tail -1 intro_survey_no_header.csv | cut -d',' -f2
  echo "----------------------------------"
  echo ""
}
sleep 1
problem5
function problem6 {
	count=$(tail -n +2 intro_survey.csv | cut -d',' -f2 | grep -ci 'yes')
	echo "Counting how many students answered Yes, and the name of the file I searched on"
	echo "$count intro_survey.csv"
	echo "---------------------------------"
	echo ""
}
sleep 1
problem6

function problem7 {
  echo "Counting how many unique replies to 'What is your favorite candy?' question"
  tail -n +2 intro_survey.csv | cut -d',' -f1 | sort -f | uniq -i -c | wc -l
  echo "------------------------------------"
  echo "" 
}
sleep 1
problem7

function problem8 {
  # Type your answer to problem #8 below this line
  echo "Not yet implemented"
}

function problem9 {
  # Type your answer to problem #9 below this line
  echo "Not yet implemented"
}
