declare -a pid at bt ct tat wt

read n

for((i=0; i<n; i++)); do
    pid[i]=$i
    ct[i]=-1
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

cnt=0
time=${at[0]}

while((cnt<n)); do
    if(( time >= ${at[cnt]} )); then
        i=0
        ready=()
        while((i<n && time>=at[i])); do
            if(( ct[i] == -1 )); then
                ready+=("$i")
            fi
            i=$((i+1))
        done

        shortest=${ready[0]}
        for id in "${ready[@]}"; do
            if(( bt[id] < bt[shortest] )); then
                shortest=$id
            elif(( bt[id] == bt[shortest] && pid[id] <= pid[shortest] )); then
                shortest=$id
            fi
        done
        ct[shortest]=$((time+bt[shortest]))
        cnt=$((cnt+1))
        time=${ct[shortest]}
    else
        time=${at[cnt]}
    fi
done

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