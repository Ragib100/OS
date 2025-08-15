# a=3

# if [[ $a -eq 5 ]]; then
# 	echo -e "Matched\n"
# else
# 	echo -e "Not matched\n"
# fi
# b=3.5

# echo "$b==3.5"
# echo "$b==3.5"|bc
# echo "$b==4.5"|bc
# echo $(echo "$b==3.5"|bc)

# if [[ $(echo "$b==3.5"|bc) -eq 1 ]]; then
# 	echo -e "Matched\n"
# else
# 	echo -e "Not matched\n"
# fi



# Associative array example
declare -A colors
colors[apple]={"red",5}
colors[banana]="yellow"
colors[grape]="purple"
# unset colors[banana]
echo ${colors[apple]} # red
echo ${colors[grape]} # purple
echo ${colors[banana]}