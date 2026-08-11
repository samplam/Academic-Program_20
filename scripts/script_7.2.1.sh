#!/bin/bash

if awk -F: '($2 != "x" ) { print "User: \"" $1 "\" is not set to shadowed passwords "}' /etc/passwd  | grep -q .; then
    echo FAIL
else
    echo PASS
fi