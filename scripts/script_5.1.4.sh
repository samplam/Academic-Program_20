#!/bin/bash

if sshd -T 2>/dev/null | grep -Pi -- '^\h*(allow|deny)(users|groups)\h+\H+' | grep -qiE '^(allowusers|allowgroups|denyusers|denygroups)'; then
    echo PASS
else
    echo FAIL
fi