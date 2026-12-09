#! /bin/bash
run() {

	read -p "What is the first number " num1
	read -p "What is the operation " opperation
	read -p "What is the second number " num2

	if [ "$opperation" == "plus" ] || [ "$opperation" == "+" ] || [ "$opperation" == "Plus" ] || [ "$opperation" == "PLUS" ]; then 
		result=$(echo "$num1 + $num2" | bc)

	elif [ "$opperation" == "minus" ] || [ "$opperation" == "-" ] || [ "$opperation" == "Minus" ] || [ "$opperation" == "MINUS" ]; then 
		result=$(echo "$num1 - $num2" | bc)

	elif [ "$opperation" == "multiplication" ] || [ "$opperation" == "*" ] || [ "$opperation" == "Multiplication" ] || [ "$opperation" == "MULTIPLICATION" ]; then 
		result=$(echo "$num1 * $num2" | bc)

	elif [ "$opperation" == "division" ] || [ "$opperation" == "/" ] || [ "$opperation" == "Division" ] || [ "$opperation" == "DIVISION" ]; then 
		result=$(echo "$num1 / $num2" | bc 2>/dev/null)

		if [ -z "$result" ]; then
			clear -x
			echo "***Error, Invalid Math Or Division by Zero***"
			run
			return

		fi	

	else
		clear -x
		echo "***Invalid opperation, please try again***"
		run
		return

	fi
	
	echo -e  "Result: $result \n\n --------------------------------------------------------- \n "

	read -p "Would you like to continue? (y/n) " continue
	
	if [ "$continue" == "y" ] || [ "$continue" == "yes" ] || [ "$continue" == "Yes" ] || [ "$continue" == "YES" ]; then
		clear -x
		run

	else

		exit

	fi	
}

clear -x
run
