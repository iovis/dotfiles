#!/usr/bin/env bash

set -euo pipefail
export LC_ALL=C

linux_sample() {
  local user nice system iowait irq softirq steal
  read -r _ user nice system idle iowait irq softirq steal _ </proc/stat

  # Count I/O wait as idle, as btop does. Guest time is already in user and nice.
  idle=$((idle + iowait))
  total=$((user + nice + system + idle + irq + softirq + steal))
}

case "$OSTYPE" in
  linux*)
    linux_sample
    old_total=$total
    old_idle=$idle
    sleep 1
    linux_sample

    elapsed=$((total - old_total))
    busy=$((elapsed - (idle - old_idle)))
    ((elapsed > 0 && busy >= 0 && busy <= elapsed)) || exit 0
    # Round to tenths of a percent before choosing the color and icon.
    tenths=$(((1000 * busy + elapsed / 2) / elapsed))
    ;;
  darwin*)
    # The idle column moves with the disk count. The first sample is since boot.
    tenths=$(/usr/sbin/iostat -w 1 -c 2 | awk '
      /us[[:space:]]+sy[[:space:]]+id/ {
        for (i = 1; i <= NF; i++) if ($i == "id") col = i
        next
      }
      col && $col ~ /^[0-9]+([.][0-9]+)?$/ && ++samples == 2 && $col <= 100 {
        printf "%.0f", 10 * (100 - $col)
      }')
    [[ -n $tenths ]] || exit 0
    ;;
  *) exit 0 ;;
esac

if ((tenths >= 800)); then
  color='#e78284' icon='≣'
elif ((tenths >= 300)); then
  color='#e5c890' icon='≡'
else
  color='#51576d' icon='='
fi

printf '#[fg=%s]%d.%d%%%s\n' "$color" "$((tenths / 10))" "$((tenths % 10))" "$icon"
