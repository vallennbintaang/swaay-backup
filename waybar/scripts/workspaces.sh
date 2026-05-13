#!/bin/bash

focused=$(swaymsg -t get_workspaces | jq '.[] | select(.focused==true).num')

occupied=$(swaymsg -t get_tree | jq '.. | select(.type?) | select(.type=="workspace") | select(.nodes|length>0) | .num')

output=""

for i in {1..10}; do
  if [ "$i" = "$focused" ]; then
    output="$output <span foreground='#E95420'>$i</span>"
  elif echo "$occupied" | grep -q "^$i$"; then
    output="$output <span foreground='#FFD65A'>$i</span>"
  else
    output="$output <span foreground='#666666'>$i</span>"
  fi
done

echo "$output"
