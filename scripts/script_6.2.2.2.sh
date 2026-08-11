#!/bin/bash

if [ -f /etc/audit/auditd.conf ]; then
    if grep -q 'max_log_file_action = keep_logs' /etc/audit/auditd.conf; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi