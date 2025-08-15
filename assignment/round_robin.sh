declare -a pid at bt ct tat wt temp_bt in_ready

read n
read quantum_time

read -a at
read -a bt

for((i=0; i<n; i++)); do
    in_ready[i]=0
    pid[i]=$i
    ct[i]=0
    tat[i]=0
    wt[i]=0
done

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

time=0
cnt=0
prev=-1
ready=()

while((cnt<n));do
    
    for((i=0; i<n; i++)); do
        if(( at[i] > time )); then
            break
        elif(( in_ready[i] == 0 && prev != i && bt[i] > 0 )); then
            ready+=("$i")
            in_ready[i]=1
        fi
    done
    
    if(( ${#ready[@]} != 0 )); then
        if(( prev != -1 )); then
            ready+=("$prev")
            in_ready[prev]=1
        fi

        id=${ready[0]}
        ready=("${ready[@]:1}")
        in_ready[id]=0

        min_time=$quantum_time
        if(( bt[id] < min_time )); then
            min_time=${bt[id]}
        fi

        time=$((time+min_time))

        bt[id]=$((bt[id]-min_time))

        if(( bt[id] == 0 )); then
            cnt=$((cnt+1))
            prev=-1
            ct[id]=$time
            tat[id]=$((ct[id]-at[id]))
            wt[id]=$((tat[id]-temp_bt[id]))
        else
            prev=$id
        fi
    else
        time=${at[cnt]}
    fi
done

bt=("${temp_bt[@]}")

echo "${pid[@]}"
echo "${at[@]}"
echo "${bt[@]}"
echo "${ct[@]}"
echo "${tat[@]}"
echo "${wt[@]}"