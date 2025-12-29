#!/usr/bin/bash

LOG_FILE='metrics.log'
[[ $EUID != 0 ]] && echo "Run with sudo..." && exit 1

function log() {
  eval $1 | tee -a $LOG_FILE
}

echo '' > $LOG_FILE
log 'echo Hostname: $(hostname)'
log 'echo ==================================================='
log 'echo Hostname Info:'
log 'hostnamectl'
log 'echo ==================================================='
log 'echo Date: $(date +%F\ %T)'
log 'echo Uptime: $(uptime)'
log 'echo Docker system:'
log 'sudo docker system df'
log 'echo Memory:'
log 'free -h'
log 'echo'
log 'echo Disk:'
log 'df -h'
log 'echo'
log 'echo Disk Utilization:'
log 'iostat -kxz 5 5'
log 'echo'
log 'echo Processes:'
log 'top -b -n 1'
log 'echo ==================================================='
log 'echo'

