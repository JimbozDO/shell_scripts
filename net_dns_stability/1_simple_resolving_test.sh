#!/bin/bash

TARGET_HOST='google.com'
DNS='' # if you need to test single particular DNS overriding /etc/resolve.conf, format @8.8.8.8 

for i in $(seq 1 500); do
    echo "Request N: $i"
    time dig $TARGET_HOST $DNS
    sleep 0.1
done
