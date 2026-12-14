#!/bin/bash

script=$(realpath "$0")
base=$(dirname "$script")
state="$base/.system_monitor.pid"

if [ "$1" != --worker ]; then
    running=false
    if [ -s "$state" ]; then
        read -r pid < "$state"
        if [ "$(ps -ww -p "$pid" -o args=)" = "bash $script --worker" ]; then
            running=true
        fi
    fi
fi

case "$1" in
    --worker)
        trap 'kill "$sleeper" 2>/dev/null; exit 0' TERM
        while true; do
            start=$SECONDS

            read -r total free memory < <(awk '
                /^MemTotal:/ { total=$2 }
                /^MemAvailable:/ { free=$2 }
                END { printf "%d %d %.2f\n", total, free, 100*(total-free)/total }
            ' /proc/meminfo)

            read -r t1 i1 < <(awk '/^cpu / { printf "%.0f %.0f\n", $2+$3+$4+$5+$6+$7+$8+$9, $5+$6; exit }' /proc/stat)
            sleep 1
            read -r t2 i2 < <(awk '/^cpu / { printf "%.0f %.0f\n", $2+$3+$4+$5+$6+$7+$8+$9, $5+$6; exit }' /proc/stat)

            cpu=$(awk -v t="$((t2-t1))" -v i="$((i2-i1))" 'BEGIN { printf "%.2f", 100*(t-i)/t }')
            disk=$(df -P / | awk 'NR==2 { sub(/%/, "", $5); print $5 }')
            read -r load rest < /proc/loadavg
            file="$base/system_report_$(date +%F).csv"

            if [ ! -s "$file" ]; then
                echo 'timestamp;all_memory;free_memory;%memory_used;%cpu_used;%disk_used;load_average_1m' > "$file"
            fi

            echo "$(date '+%F %T');$total;$free;$memory;$cpu;$disk;$load" >> "$file"

            sleep "$((600 - SECONDS + start))" &
            sleeper=$!
            wait "$sleeper"
            sleeper=''
        done
        ;;
    START)
        if $running; then
            echo "Already running (PID: $pid)"
        else
            nohup bash "$script" --worker </dev/null >/dev/null 2>&1 &
            echo "$!" > "$state"
            echo "Started (PID: $!)"
        fi
        ;;
    STOP)
        if $running; then
            kill "$pid"
            while [ "$(ps -ww -p "$pid" -o args=)" = "bash $script --worker" ]; do
                sleep 0.1
            done
            rm -f "$state"
            echo 'Stopped'
        else
            echo 'Not running'
        fi
        ;;
    STATUS)
        if $running; then
            echo "Running (PID: $pid)"
        else
            echo 'Not running'
        fi
        ;;
esac
