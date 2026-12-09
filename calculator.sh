#! /bin/bash

solve-problem(){
	read -p $'Please write out the problem you want solved ' problem
	time_stamp=$(date 2>/dev/null)

	result=$(echo "scale=2; $problem" | bc 2>/dev/null)

	if [ -z "$result" ]; then
		echo -e "\n***Error - invalid math or divide by zero error*** \n"
		solve-problem
	else 
		echo -e "\nResult: $result"

{
		echo -e "\n$time_stamp"
		echo -e "\n$problem = $result"
		echo -e "\n\n------------------------------------------ \n"
} >> ~/receipt-for-calculator.txt
	fi

	read -p $'\nDo you want to continue? (y/n) ' continue

	if [ "$continue" == "y" ] || [ "$continue" == "Y" ] || [ "$continue" == "yes" ] || [ "$continue" == "YES" ] || [ "$continue" == "Yes" ]; then
		clear -x
		solve-problem
	else
		echo -e "\n "
		exit
	fi
	}

clear -x



if [ ! -f ~/receipt-for-calculator.txt  ]; then
	echo -e "creating file to store text"
	touch ~/receipt-for-calculator.txt
fi

solve-problem

