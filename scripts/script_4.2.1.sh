#!/bin/bash

if dpkg-query -s ufw &>/dev/null; then
    echo PASS
else
    echo FAIL
fi