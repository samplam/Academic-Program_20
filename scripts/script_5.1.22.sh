#!/bin/bash

if sshd -T 2>/dev/null | grep -iq '^usepam yes$'; then
    echo PASS
else
    echo FAIL
fi