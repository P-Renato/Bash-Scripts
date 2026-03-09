#!/bin/bash

echo "Insert a name for a new folder you are going to create"

read dirName
mkdir $dirName
cd $dirName
for x in {1..10};
do
  echo "This is file number $x in directory $dirName" > "newFile${x}-${dirName}.txt"
done

echo "*"
sleep 1 

echo "**" 
sleep 1
echo "***"
sleep 1

echo "****"
sleep 1

echo "*****"
sleep 1

echo "Your folder is created. Would you like to see it?(y/n)"
read answer

if [[ $answer == "y" || $answer == "Y" ]]; then
  ls -la
fi

cd ..

echo "Now let's create another folder, Can you give it another name?"
read dirName2
mkdir $dirName2

echo "Choose how many files we are moving to $dirName2. Pick a number between 1-10 (1-10)"
read fileQuan

echo "Moving $fileQuan files to $dirName2..."

for((i=1; i<=fileQuan;i++)); do
  if [ -f "$dirName/newFile${i}-${dirName}.txt ]; then
    mv "$dirName/newFile${i}-${dirName}.txt" "$dirName2/"
    echo "Moved newFile${i}-${dirName}.txt to $dirName2/"
  else 
    echo "File newFile${i}-${dirName}.txt not found"
  fi
done

sleep 1

echo "Done! Here's what is $dirName2 now:"
ls -la "$dirName2"
