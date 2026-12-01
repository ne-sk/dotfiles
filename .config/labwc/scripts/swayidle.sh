#!/bin/sh
swayidle -w \
	timeout 900 'swaylock -f' \
  timeout 1200 'systemctl suspend' \
	before-sleep 'swaylock -f'
