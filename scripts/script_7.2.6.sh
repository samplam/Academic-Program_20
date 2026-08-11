#!/bin/bash

if while read -r l_count l_gid; do
    if [ "$l_count" -gt 1 ]; then
        echo "Duplicate GID: \"$l_gid\" Groups: \"$(awk -F: '($3 == n) { print $1 }' n=$l_gid /etc/group | xargs)\""
    fi
done < <(cut -f3 -d":" /etc/group | sort -n | uniq -c) | grep -q .; then
    echo FAIL
else
    echo PASS
fi