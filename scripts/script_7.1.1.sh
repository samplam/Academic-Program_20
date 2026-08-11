#!/bin/bash

perm=$(stat -Lc '%a' /etc/passwd)
uid=$(stat -Lc '%u' /etc/passwd)
gid=$(stat -Lc '%g' /etc/passwd)

if [ "$uid" -eq 0 ] && [ "$gid" -eq 0 ]; then
    if [ $((8#$perm)) -le 644 ]; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi