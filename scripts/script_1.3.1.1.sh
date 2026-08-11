#!/bin/bash

if dpkg-query -s apparmor &>/dev/null && dpkg-query -s apparmor-utils &>/dev/null; then
    echo PASS
else
    echo FAIL
fi
