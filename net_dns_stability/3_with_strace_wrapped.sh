#!/bin/bash

TARGET_HOST='https://example.com/version.json'
CMD="curl -s $TARGET_HOST"
FULL_LOG="strace_full.log"
TMP_LOG="tmp_strace.log" 	# to have clear log sequence

> "$FULL_LOG"

for i in $(seq 1 500); do
    echo "========== Request N: $i ==========" >> "$FULL_LOG"

    > "$TMP_LOG" 

    { time strace -f -tt -e trace=network -s 1000 bash -c "$CMD"; } 2> "$TMP_LOG"      # -f forked processes, -tt time in milliseconds, -e trace=network only system calls related to network, -s max strace line lenght
    cat "$TMP_LOG" >> "$FULL_LOG"
    echo >> "$FULL_LOG"

    sleep 0.1
done
