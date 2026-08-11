#!/usr/bin/env bash 
 
{ 
   active_firewall=() firewalls=("ufw" "nftables" "iptables") 
   for firewall in "${firewalls[@]}"; do 
      case $firewall in 
         nftables) 
            cmd="nft" ;; 
         *) 
            cmd=$firewall ;; 
      esac           
      if command -v $cmd &> /dev/null && systemctl is-enabled --quiet $firewall && systemctl is-active --quiet $firewall; then 
         active_firewall+=("$firewall") 
      fi 
   done 
   if [ ${#active_firewall[@]} -eq 1 ]; then 
      echo PASS
   elif [ ${#active_firewall[@]} -eq 0 ]; then 
      echo FAIL 
   else 
      echo FAIL 
   fi   
}