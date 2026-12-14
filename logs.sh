#!/bin/bash

log=$1
word=$2
matches=$(mktemp ./matched_lines_XXXXXX.txt)

grep -aF -- "$word" "$log" > "$matches"
if [ "$?" -gt 1 ]; then
    rm "$matches"
    exit 1
fi

summary=$(mktemp ./match_count_XXXXXX.txt)
echo "Количество строк: $(wc -l < "$matches")" | tee "$summary"
