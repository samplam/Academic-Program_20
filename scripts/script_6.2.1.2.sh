#!/bin/bash

if systemctl is-enabled auditd | grep -q '^enabled'; then
    if systemctl is-active auditd | grep -q '^active'; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi