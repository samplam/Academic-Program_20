#!/bin/bash

perm=$(stat -Lc '%a' /etc/group)
uid=$(stat -Lc '%u' /etc/group)
gid=$(stat -Lc '%g' /etc/group)

if [ "$uid" -eq 0 ] && [ "$gid" -eq 0 ]; then
    if [ $((8#$perm)) -le 644 ]; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi