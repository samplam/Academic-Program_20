#!/bin/bash

# Capturer la sortie.
output=$(stat -Lc 'Access: (%#a/%A)  Uid: ( %u/ %U) Gid: ( %g/ %G)' /boot/grub/grub.cfg)

# Découper la sortie.
perm=$(echo "$output" | grep -oP 'Access: \(\K[0-9]+')
uid=$(echo "$output" | grep -oP 'Uid: \( *\K[0-9]+')
gid=$(echo "$output" | grep -oP 'Gid: \( *\K[0-9]+')

# Comparer les éléments selon le contrôle CIS.
if [ "$uid" -eq 0 ] && [ "$gid" -eq 0 ] && [ "$perm" -le 600 ]
then
    echo PASS
else
    echo FAIL
fi