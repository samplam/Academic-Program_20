#!/bin/bash

if grep -P -- 'lo|127.0.0.0' /etc/ufw/before.rules | grep -q 'ufw-before-input -i lo -j ACCEPT' && grep -P -- 'lo|127.0.0.0' /etc/ufw/before.rules | grep -q 'ufw-before-output -o lo -j ACCEPT'; then
    if ufw status verbose | grep -q 'DENY IN.*127\.0\.0\.0/8' && ufw status verbose 2>/dev/null | grep -q 'DENY IN.*::1'; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi