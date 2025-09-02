#!/bin/sh

logread | grep "Received DHCP NAK"
if [ $? == 0 ]
then
  logger "restarting router now"
  reboot
fi
