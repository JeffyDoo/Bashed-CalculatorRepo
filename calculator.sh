#!/bin/bash

doContinue() {
	read -p $'\n\nDo you want to continue? (y/n) ' askContinue
	echo -e "\n"

	askContinue="${askContinue,,}"
	
	if [ "$askContinue" == "y" ] || [ "$askContinue" == "yes" ]; then
		solveProblem
	elif [ "$askContinue" == "n" ] || [ "$askContinue" == "no" ]; then
		exit
	else
		echo -e "\n***ERROR: Please input a valid input***\n"
		doContinue
	fi
}

solveProblem(){
	read -p $'Please write out the problem you want solved: ' problem
	time_stamp=$(date 2>/dev/null)

	if [[ -z "$varPath" ]]; then
	    wait "$varPid" 2>/dev/null
	    varPath=$(<"$tmpVarPath")
	    rm -f "$tmpVarPath"
	    if [[ -z "$varPath" ]]; then
	        varPath="$HOME/vars-for-calculator.txt"
	        touch "$varPath"
	    fi
	fi
	
	if [[ "$problem" == *" is "* ]]; then
		var="${problem% is*}"
		var="${var# }"
		var="${var,,}"
		value="${problem% }"
		value="${value#* is }"
		thing="${var}=${value};"	
		kept_vars=$(grep -v "^${var}=" "$varPath" 2>/dev/null)
		{ echo "$kept_vars"; echo "$thing"; } > "$varPath"
		doContinue
		return
	elif [[ "$problem" == *"clear"* ]]; then
		read -r -p $'\n\nAre you sure you want to clear all saved variables? (y/n) ' confirm
		confirm="${confirm,,}"
		if [[ "$confirm" == "y" ]]; then
			echo "" > "$varPath"
			echo -e "\n\nSaved variables cleared."
			doContinue
		else
			echo -e "\n\nCanceling clear."
			doContinue
		fi
		return
	fi

	vars=$( cat "$varPath" )
	stored_vars="$vars"

	result=$(echo "scale=2; $stored_vars $problem" | bc -l 2>&1)
	result="${result%.00}"

	if [ -z "$result" ] || [[ "${result,,}" == *"error"* ]]; then
		echo -e "\n***Error - invalid math or divide by zero error***\n"
		solveProblem
		return
	else 
		echo -e "\n\nResult: $result"
		
		if [[ -z "$reciptPath" ]]; then
		    wait "$reciptPid" 2>/dev/null
		    reciptPath=$(<"$tmpReciptPath")
		    rm -f "$tmpReciptPath"
		    if [[ -z "$reciptPath" ]]; then
		        reciptPath="$HOME/receipt-for-calculator.txt"
		        touch "$reciptPath"
		    fi
		fi
	
		{
			echo -e "\n$time_stamp"
			echo -e "\n$problem = $result"
			echo -e "\n\n------------------------------------------ \n"
		} >> "$reciptPath"
		doContinue
	fi
}

tmpReciptPath=$(mktemp)
(
    p=$(locate -b -i '\receipt-for-calculator.txt' 2>/dev/null | head -n 1)
    [[ -z "$p" || ! -f "$p" ]] && p=$(find "$HOME" -path "$HOME/.*" -prune -o -name "receipt-for-calculator.txt" -print -quit 2>/dev/null)
    echo "$p" > "$tmpReciptPath"
) &

reciptPid=$!

tmpVarPath=$(mktemp)
(
    v=$(locate -b -i '\vars-for-calculator.txt' 2>/dev/null | head -n 1)
    [[ -z "$v" || ! -f "$v" ]] && v=$(find "$HOME" -path "$HOME/.*" -prune -o -name "vars-for-calculator.txt" -print -quit 2>/dev/null)
    echo "$v" > "$tmpVarPath"
) &

varPid=$!

clear -x
solveProblem
