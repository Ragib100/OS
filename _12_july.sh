read -p "Enter username and pass " name pass
echo "The username is $name and password is $pass"

num1=5.5
num2=7.6
sum=$(echo "$num1+$num2"|bc)
echo "The sum is $sum"
