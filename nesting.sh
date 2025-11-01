echo "Method 1:"

c=1;     # count from 1

for i in {a..d}; do       #outer loop over letters
    for ((j=1; j<=c; j++)) do     # inner loop repeats 'c' times
	echo ${i}   # print the letter
    done
    echo    # blank line between groups
    let c+=1     # increase repetition count
done



echo "Method 2:"

letters=("a" "b" "c" "d")   # array of letters

count=1

for letter in "${letters[@]}"; do
    for ((i=1; i<=count; i++)); do
	echo -n "$letter"  # prints letter without newline
	echo     # newline after each letter
    done
    echo     # blank line after group
    ((count++))
done

# Method 1 uses brace expansion {a..d} with a counter (c) to set repetitions.
# Method 2 usese an array of letters and a counter tied to the index for repetition
