#!/bin/bash

# Capturer la sortie.
output=$(apparmor_status)

# Découper la sortie pour les profiles.
loaded=$(echo "$output" | grep "profiles are loaded" | awk '{print $1}')
enforce=$(echo "$output" | grep "profiles are in enforce mode" | awk '{print $1}')
complain=$(echo "$output" | grep "profiles are in complain mode" | awk '{print $1}')

# Découper la sortie pour les processus.
process_defined=$(echo "$output" | grep "processes have profiles defined" | awk '{print $1}')
process_enforce=$(echo "$output" | grep "processes are in enforce mode" | awk '{print $1}')
process_complain=$(echo "$output" | grep "processes are in complain mode" | awk '{print $1}')
process_unconfined=$(echo "$output" | grep "processes are unconfined" | awk '{print $1}')

# Comparer les éléments selon le contrôle CIS.
if [ "$loaded" -gt 0 ] &&
   [ "$complain" -eq 0 ] &&
   [ "$enforce" -gt 0 ] &&
   [ "$process_defined" -gt 0 ] &&
   [ "$process_complain" -eq 0 ] &&
   [ "$process_unconfined" -eq 0 ]
then
    echo PASS
else
    echo FAIL
fi