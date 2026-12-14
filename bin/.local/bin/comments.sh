#!/bin/bash

SYMBOL="#"
STRING_LEN=50
messages=("GENERAL CONFIG")

for msg in "${messages[@]}"; do
    total_symbols=$(($STRING_LEN - ${#msg}))

    div=$(((total_symbols / 2) - 2))
    mod=$(((total_symbols % 2)))

    buf_msg=$(printf '%*s' $div '' | tr ' ' '#')
    printf '%s %s %s\n' $buf_msg "$msg" $buf_msg
done
