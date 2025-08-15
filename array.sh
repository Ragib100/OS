#echo -n "Enter the number of elements"
#read n

declare -a arr

read -a arr

n=${#arr[@]}

echo "Original array is ${arr[@]}"

echo -e "Number of elements is $n"

for((i=0;i<n-1;i++)); do
	for((j=i+1;j<n;j++)); do
		if [[ ${arr[i]} -gt ${arr[j]} ]]; then
			temp=${arr[i]}
			arr[i]=${arr[j]}
			arr[j]=$temp
		fi
	done
done

echo -e "After sorting ${arr[@]}"