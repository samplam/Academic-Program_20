#!/bin/bash

if [ -d /etc/audit/rules.d ] && grep -Ph -- '^\h*-e\h+2\b' /etc/audit/rules.d/*.rules | tail -1 | grep -q -- '-e 2'; then
    echo PASS
else
    echo FAIL
fi