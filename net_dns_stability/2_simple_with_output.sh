#!/bin/bash

TARGET_HOST='google.com'
DNS='' 				# if you need to test single particular DNS overriding /etc/resolve.conf, format @8.8.8.8
OUTPUT_FILE="dns_test.log"
TCP='' 				# if required to check via TCP use +tcp

> "$OUTPUT_FILE"		# clean log file before each run

for i in $(seq 1 500); do
    echo "Request N: $i" | tee -a "$OUTPUT_FILE"

    echo "Testing $TARGET_HOST" | tee -a "$OUTPUT_FILE"
    { time dig $TCP $TARGET_HOST $DNS; } 2>&1 | tee -a "$OUTPUT_FILE"

    echo "----------------------------------------" | tee -a "$OUTPUT_FILE"
    sleep 0.1
done
