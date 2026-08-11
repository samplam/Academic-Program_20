#!/bin/bash

if dpkg-query -s sudo &>/dev/null; then
    echo PASS
else
    if dpkg-query -s sudo-ldap &>/dev/null; then
        echo PASS
    else
        echo FAIL
    fi
fi