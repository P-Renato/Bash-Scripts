#!/bin/bash

echo "Names with at least one number"
grep -E '[0-9]' ./names.txt
echo "----------------"
grep -E '[[:digit:]]' ./names.txt
echo '============================'

sleep 1

echo 'Names that are exactly 4 characters long'
grep -E '^[a-zA-Z]{4}$' ./names.txt
echo '--------------'
grep -E '^[[:alpha:]]$' ./names.txt

sleep 1
echo '==============================='
echo 'First names and last names'
grep -E '^[A-Z][a-z]+ [A-Z][a-z]+$' ./names.txt

echo '=============================='

sleep 1
echo 'Emails with max 16 characters long before @' 
grep -E '^[a-zA-Z0-9._%+-]{1,16}@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$' ../../Desktop/DCI-Lessons/Bash_Scripts/exercises_downloads/hw6/emails.txt
echo '==============================='

sleep 1
echo 'Passwords with at least 8 characters, letters or numbers'
grep -E '[a-zA-Z0-9]{8,}' ./passwords.txt
echo '================================'

sleep 1 
echo "Emails with the same surname in the email"
grep -E '^[a-z]+ ([a-z]+), \1@' ./emails.txt
echo "--------------------------------------"
grep -E '^[a-z]+ ([a-z]+), \1@[a-z\.]+' ./emails.txt

