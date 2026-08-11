#!/bin/bash

perm=$(stat -Lc '%a' /etc/shells)
uid=$(stat -Lc '%u' /etc/shells)
gid=$(stat -Lc '%g' /etc/shells)

if [ "$uid" -eq 0 ] && [ "$gid" -eq 0 ]; then
    if [ $((8#$perm)) -le 644 ]; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi