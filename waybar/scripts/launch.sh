#!/bin/bash
pkill waybar
pkill swaync

sleep 0.5

waybar &
swaync &
