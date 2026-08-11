#!/bin/bash

if ! dpkg-query -s nfs-kernel-server &>/dev/null; then
    echo PASS
else
    if systemctl is-enabled nfs-server.service 2>/dev/null | grep -q 'enabled'; then
        echo FAIL
    else
        if systemctl is-active nfs-server.service 2>/dev/null | grep -q '^active'; then
            echo FAIL
        else
            echo PASS
        fi
    fi
fi