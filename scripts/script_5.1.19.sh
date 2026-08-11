#!/bin/bash

if sshd -T 2>/dev/null | grep -iq '^permitemptypasswords no$'; then
    echo PASS
else
    echo FAIL
fi