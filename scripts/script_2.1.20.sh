#!/bin/bash

if dpkg-query -s xserver-common &>/dev/null; then
    echo FAIL
else
    echo PASS
fi