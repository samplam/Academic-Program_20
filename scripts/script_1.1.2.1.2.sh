#!/bin/bash

output=$(findmnt -kn /tmp | grep -v nodev)

if [ -z "$output" ]; then
    echo PASS
else
    echo FAIL
fi
