#!/bin/bash

if ufw status numbered | grep -Eq '^[0-9]+'; then
    echo PASS
else
    echo FAIL
fi