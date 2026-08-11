#!/bin/bash

if dpkg-query -s iptables &>/dev/null && dpkg-query -s iptables-persistent &>/dev/null; then
    echo PASS
else
    echo FAIL
fi