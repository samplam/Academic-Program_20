#!/bin/bash

if dpkg-query -s auditd &>/dev/null; then
    if dpkg-query -s audispd-plugins &>/dev/null; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi