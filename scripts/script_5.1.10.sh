#!/bin/bash

if sshd -T 2>/dev/null | grep -iq '^hostbasedauthentication no$'; then
    echo PASS
else
    echo FAIL
fi