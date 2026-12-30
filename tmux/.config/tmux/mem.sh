#!/bin/sh
# Memory readout for the tmux status line.
#
# This lives in a script rather than inline in tmux.conf on purpose: tmux runs
# the status template through strftime, so a bare %d inside #(...) is replaced
# by the day of the month before the shell ever runs. Keeping the format string
# in a file keeps tmux's hands off it.
#
# "used" is MemTotal - MemAvailable, which is what `free` calls used: it counts
# reclaimable page cache as free, so it tracks real pressure rather than
# scaring you with cache.
awk '
  /^MemTotal:/     { total = $2 }
  /^MemAvailable:/ { avail = $2 }
  END {
    used = total - avail
    printf "%.1fG/%.0fG %d%%", used / 1048576, total / 1048576, used * 100 / total
  }
' /proc/meminfo
