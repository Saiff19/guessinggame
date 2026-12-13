#!/usr/bin/env bash

count_files() {
    local file total=0
    shopt -s dotglob nullglob
    for file in ./*; do
        if [[ -f $file && ! -L $file ]]; then
            ((total += 1))
        fi
    done
    printf '%d\n' "$total"
}

answer=$(count_files)
printf 'How many regular files are in this directory? Include hidden files.\n'
while true; do
    printf 'Your guess: '
    read -r guess || exit 1
    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo 'Please enter a nonnegative whole number.'
        continue
    fi
    while [[ $guess == 0?* ]]; do
        guess=${guess#0}
    done
    if [[ $guess == "$answer" ]]; then
        echo "Congratulations! The correct count is $answer."
        break
    elif (( ${#guess} > ${#answer} || 10#$guess > answer )); then
        echo 'Too high. Try again.'
    else
        echo 'Too low. Try again.'
    fi
done
