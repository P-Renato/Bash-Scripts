#!/bin/bash

problem4() {
    echo "Credit Card Validation - Master Card"
    grep -E '5[0-9]{3} [0-9]{4} [0-9]{4} [0-9]{4}' ./cards.txt
    echo "----------------------------------"
    echo ""
}
problem4
problem5() {
    echo "Credit Card Validation - Visa"
    grep -E '^4[0-9]{3} [0-9]{4} [0-9]{4} [0-9]{,4}' ./cards.txt
    echo "--------------------------------"
    echo ""
}
problem5
sleep 1
problem6() {
    echo "Printing all DNA sequences from dna.txt"
    grep -E '^[CATGcatg]+$' ./dna.txt
    echo "------------------------"
    echo ""
}
problem6
problem7() {
    echo "Printing all NOT DNA sequences from dna.txt"
    grep -v -E '^[CATGcatg]+$' ./dna.txt
    echo "-----------------------------"
    echo ""
}
problem7
sleep 1
problem8() {
    echo "Printing all DNA sequences with the word 'CAT' in it, preceded by the name of DNA"
    grep -B1 -E 'CAT' dna.txt | grep -E '^[ATGCatgc]+$|^[A-Za-z ]'
    echo "-------------------------------------"
    echo ""
    echo "Same output using 'awk' instead of 'grep'"
    awk 'NR % 2 == 1 {name= $0} NR % 2 == 0 && $0 ~ /CAT/ {print name; print $0}' ./dna.txt
    echo "========================================="
    echo ""
}
problem8

problem9() {
    echo "Printing all DNA sequences the start and end with the same 'codon'"
    grep -E '^([ATGCatgc]{3}).*\1$' ./dna.txt
    echo "--------------------------------------"
    echo ""
}
problem9
problem10() {
    echo "Printing all DNA sequences that can be divided into codons(by 3)"
    grep -E '^([ATGCatgc]{3})+$' ./dna.txt
    echo "----------------------------------"
    echo ""
}
sleep 1
problem10
problem11() {
    echo "First let's print only genes the start with ATG"
    grep -i -E '^ATG' ./dna.txt
    echo "--------------------------"
    echo ""
    echo "Second we print genes ending with TAA, TAG, or TGA"
    grep -i -E '(TAA|TAG|TGA)$' ./dna.txt
    echo "--------------------------------"
    echo ""
    echo "For now we print the combination of last two"
    grep -E '^ATG[ATGC]*(TAA|TAG|TGA)$' ./dna.txt
    echo "-----------------------"
    echo ""
    echo "Finally we print the combination that are 5 codons long, so 15 in total"
    grep -i -E '^ATG[ATGC]{9,}(TAA|TAG|TGA)$' ./dna.txt 
    echo "------------------------------------"
    echo ""
}
problem11
