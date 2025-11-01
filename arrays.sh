#!/bin/bash

# Load each column into arrays
arrayOne=(`cat Array_list.txt | awk '{print $1}'`)
arrayTwo=(`cat Array_list.txt | awk '{print $2}'`)
arrayThree=(`cat Array_list.txt | awk '{print $3}'`)
arrayFour=(`cat Array_list.txt | awk '{print $4}'`)

length=${#arrayOne[@]}

c=0

while [ $c -lt $length ]; do
  
  # For rows 0-4, print column1 + column2
  if [ $c -lt 5 ]; then
    echo "${arrayOne[$c]}${arrayTwo[$c]}" 
  
  # For rows 5-9, print column3 + column4
  elif [ $c -ge 5 ]; then
    echo "${arrayThree[$c]} "and" ${arrayFour[$c]}"
  
  fi
  
  let c=$[$c+1]

done


