#!/bin/bash

if ufw status verbose | grep -qE 'Default:\s*(deny|reject|disabled)\s*\(incoming\)' && ufw status verbose | grep -qE 'Default:\s*(deny|reject|disabled)\s*\(outgoing\)' && ufw status verbose | grep -qE 'Default:\s*(deny|reject|disabled)\s*\(routed\)'; then
    echo PASS
else
    echo FAIL
fi