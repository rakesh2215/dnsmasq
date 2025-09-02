#!/bin/sh
ping -c 1 google.com &> /etc/bad_addr
grep bad /etc/bad_addr 

if [ $? == 0 ]; then
   logger "dns bad address hit. Restarting dns"
   /etc/init.d/dnsmasq restart
else
   logger "ping to google worked. Not restarting dns"
fi
