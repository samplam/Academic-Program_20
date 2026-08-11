#!/usr/bin/env bash

{ 
    l_output="" l_output2="" 
        if systemctl is-active --quiet rsyslog; then 
            l_output="$l_output\n - rsyslog is in use\n- follow the recommendations in Configure rsyslog subsection only" 
        elif systemctl is-active --quiet systemd-journald; then 
            l_output="$l_output\n - journald is in use\n- follow the recommendations in Configure journald subsection only" 
        else 
            echo -e "unable to determine system logging"
            l_output2="$l_output2\n - unable to determine system logging\n- Configure only ONE system logging: rsyslog OR journald" 
        fi 
        if [ -z "$l_output2" ]; then 
            echo PASS 
        else 
            echo FAIL 
        fi 
}