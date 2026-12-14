#!/bin/bash

doContinue() {
	read -p $'\nDo you want to continue? (y/n) ' askContinue
	echo -e "\n"

	askContinue="${askContinue,,}"
	
	if [ "$askContinue" == "y" ] || [ "$askContinue" == "yes" ]; then
	#	clear -x
		solve-problem
	elif [ "$askContinue" == "n" ] || [ "$askContinue" == "no" ]; then
		echo -e "\n "
		exit
	else
		echo -e "***ERROR: Please input a valid input***"
		doContinue
	fi
}

solve-problem(){
	read -p $'Please write out the problem you want solved ' problem
	time_stamp=$(date 2>/dev/null)

	result=$(echo "scale=2; $problem" | bc 2>&1)
	result="${result%.00}"

	if [ -z "$result" ] || [[ "${result,,}" == *"error"* ]]; then
		echo -e "\n***Error - invalid math or divide by zero error*** \n"
		solve-problem
		return
	else 
		echo -e "\nResult: $result"
		{
			echo -e "\n$time_stamp"
			echo -e "\n$problem = $result"
			echo -e "\n\n------------------------------------------ \n"
		} >> ~/receipt-for-calculator.txt
		doContinue
	fi

clear -x

}


if [ ! -f ~/receipt-for-calculator.txt  ]; then
	echo -e "creating file to store text"
	touch ~/receipt-for-calculator.txt
fi

clear -x

solve-problem
