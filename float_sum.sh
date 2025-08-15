a=3.50
b=4.50
echo "$a+$b*3"
echo "$a+$b*3"|bc
echo "($a+$b)*3"|bc
res=$a*2+$b/2
echo $res
echo "$res"|bc
echo "scale=3;$res"|bc
