#!/bin/sh
case "$(ps | grep -v grep |grep -c "dnsmasq")" in
0)  logger "Restarting dnsmasq"
    /etc/init.d/dnsmasq restart
    ;;
1)  logger "dnsmasq already running"
    ;;
*)  logger "wtf!!"
    ;;
esac
