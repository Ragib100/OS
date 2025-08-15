declare -a pid at bt ct tat wt temp_bt

read n

for((i=0; i<n; i++)); do
    pid[i]=$i
done

read -a at
read -a bt

swap() {
    local temp=${!1}
    eval "$1=\${!2}"
    eval "$2=\$temp"
}

do_swap() {
    local j=$1
    swap at[$j] at[$((j+1))]
    swap bt[$j] bt[$((j+1))]
    swap pid[$j] pid[$((j+1))]
}

for((i=1; i<n; i++)); do
    for((j=0; j<n-i; j++)); do
        if(( at[j] > at[j+1] )); then
            do_swap $j
        elif(( at[j] == at[j+1] )); then
            if(( bt[j] > bt[j+1] )); then
                do_swap $j
            elif(( bt[j] == bt[j+1] && pid[j] > pid[j+1] )); then
                do_swap $j
            fi
        fi
    done
done

temp_bt=("${bt[@]}")

cnt=0
time=0

while((cnt<n)); do
    if(( time >= ${at[cnt]} )); then
        ready=()
        for((i=0; i<n; i++)); do
            if(( at[i] > $time )); then
                break
            elif(( bt[i] > 0 )); then
                ready+=("$i")
            fi
        done

        shortest=${ready[0]}
        for id in "${ready[@]}"; do
            if(( bt[id] < bt[shortest] )); then
                shortest=$id
            elif(( bt[id] == bt[shortest] && pid[id] <= pid[shortest] )); then
                shortest=$id
            fi
        done

        bt[shortest]=$((bt[shortest]-1))
        if(( bt[shortest] == 0 )); then
            ct[shortest]=$((time+1))
            cnt=$((cnt+1))
        fi
        time=$((time+1))

    else
        time=$((time+1))
    fi
done

bt=()
bt=("${temp_bt[@]}")

for((i=0; i<n; i++)); do
    tat[i]=$((ct[i]-at[i]))
    wt[i]=$((tat[i]-bt[i]))
done

echo "${pid[@]}"
echo "${at[@]}"
echo "${bt[@]}"
echo "${ct[@]}"
echo "${tat[@]}"
echo "${wt[@]}"