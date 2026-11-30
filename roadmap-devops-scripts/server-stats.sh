#!/usr/bin/env bash
#
# server-stats.sh - Analyse basic server performance stats
# Usage: ./server-stats.sh        (use sudo to also see failed login attempts)

set -u

divider() { printf '%*s\n' 60 '' | tr ' ' '-'; }
header()  { echo; divider; echo " $1"; divider; }

# ---------- CPU ----------
# Reads /proc/stat twice, 1 second apart, and compares busy vs idle time.
cpu_usage() {
  local u n s i w irq sirq st
  read -r _ u n s i w irq sirq st _ < /proc/stat
  local idle1=$((i + w)) total1=$((u + n + s + i + w + irq + sirq + st))
  sleep 1
  read -r _ u n s i w irq sirq st _ < /proc/stat
  local idle2=$((i + w)) total2=$((u + n + s + i + w + irq + sirq + st))
  awk -v dt=$((total2 - total1)) -v di=$((idle2 - idle1)) \
    'BEGIN { printf "Total CPU usage: %.1f%%\n", (dt - di) * 100 / dt }'
}

# ---------- Memory ----------
memory_usage() {
  awk '/^MemTotal:/ {t=$2} /^MemAvailable:/ {a=$2}
       END {
         u = t - a
         printf "Total: %.2f GiB\n", t/1048576
         printf "Used:  %.2f GiB (%.1f%%)\n", u/1048576, u*100/t
         printf "Free:  %.2f GiB (%.1f%%)\n", a/1048576, a*100/t
       }' /proc/meminfo
}

# ---------- Disk ----------
# Sums all real filesystems (skips tmpfs, overlay, etc.).
disk_usage() {
  df -P -k -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null |
    awk 'NR > 1 { t += $2; u += $3; a += $4 }
         END {
           printf "Total: %.2f GiB\n", t/1048576
           printf "Used:  %.2f GiB (%.1f%%)\n", u/1048576, u*100/t
           printf "Free:  %.2f GiB (%.1f%%)\n", a/1048576, a*100/t
         }'
  echo
  df -h -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null
}

# ---------- Processes ----------
top_cpu()    { ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6; }
top_memory() { ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -n 6; }

# ---------- Stretch goals ----------
os_info() {
  local name
  name=$( . /etc/os-release 2>/dev/null && echo "${PRETTY_NAME:-unknown}" )
  echo "OS:           ${name:-unknown}"
  echo "Kernel:       $(uname -r)"
  echo "Hostname:     $(hostname)"
  echo "Uptime:       $(uptime -p 2>/dev/null || uptime)"
  echo "Load average: $(cut -d' ' -f1-3 /proc/loadavg)  (1, 5, 15 min)"
}

logged_in_users() {
  echo "Logged in users: $(who | wc -l)"
  who
}

failed_logins() {
  local f
  for f in /var/log/auth.log /var/log/secure; do
    if [ -r "$f" ]; then
      echo "Failed login attempts: $(grep -c 'Failed password' "$f")  (from $f)"
      return
    fi
  done
  if [ "$(id -u)" -eq 0 ] && command -v lastb >/dev/null; then
    echo "Failed login attempts: $(lastb 2>/dev/null | grep -vc -e '^$' -e '^btmp')"
    return
  fi
  echo "Failed login attempts: n/a (run with sudo to read auth logs)"
}

# ---------- Main ----------
echo "Server Performance Stats - $(date)"

header "System Info";               os_info
header "CPU Usage";                 cpu_usage
header "Memory Usage";              memory_usage
header "Disk Usage";                disk_usage
header "Top 5 Processes by CPU";    top_cpu
header "Top 5 Processes by Memory"; top_memory
header "Users";                     logged_in_users
header "Security";                  failed_logins
echo
