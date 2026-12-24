#!/bin/bash

#auto-backup script using cron jobs

tar -czf backup_$(date +%F).tar.gz /home/prathamesh/Downloads

