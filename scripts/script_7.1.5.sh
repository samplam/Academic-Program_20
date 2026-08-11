#!/bin/bash

perm=$(stat -Lc '%a' /etc/shadow)
uid=$(stat -Lc '%u' /etc/shadow)
gid=$(stat -Lc '%g' /etc/shadow)

if [ "$uid" -eq 0 ]; then
    if [ $((8#$perm)) -le 640 ]; then
        if [ "$gid" -eq 0 ] || [ "$(stat -Lc '%G' /etc/shadow)" = "shadow" ]; then
            echo PASS
        else
            echo FAIL
        fi
    else
        echo FAIL
    fi
else
    echo FAIL
fi