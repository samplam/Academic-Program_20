#!/bin/bash

output=$(findmnt -kn /tmp | grep -v noexec)

if [ -z "$output" ]; then
    echo PASS
else
    echo FAIL
fi