#!/bin/bash

if dpkg-query -s rsyslog &>/dev/null; then
    echo PASS
else
    echo FAIL
fi