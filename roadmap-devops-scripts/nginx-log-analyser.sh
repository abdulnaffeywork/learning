#!/usr/bin/env bash
#
# nginx-log-analyser.sh - Summarise an nginx access log
# Usage: ./nginx-log-analyser.sh <access-log-file>

set -u

LOG_FILE="${1:-}"

if [ -z "$LOG_FILE" ] || [ ! -f "$LOG_FILE" ]; then
  echo "Usage: $(basename "$0") <access-log-file>" >&2
  exit 1
fi

# Reads one value per line from stdin and prints the 5 most frequent
# as "<value> - <count> requests"
top5() {
  sort | uniq -c | sort -rn | head -n 5 |
    sed -E 's/^ *([0-9]+) (.*)$/\2 - \1 requests/'
}

# A combined-format nginx line looks like:
# IP - - [date] "METHOD /path HTTP/1.1" STATUS SIZE "referrer" "user agent"
# Splitting on " gives:  $1 = IP and date, $2 = request line,
#                        $3 = status and size, $4 = referrer, $6 = user agent

echo "Top 5 IP addresses with the most requests:"
awk '{ print $1 }' "$LOG_FILE" | top5

echo
echo "Top 5 most requested paths:"
awk -F'"' '{ split($2, req, " "); if (req[2] != "") print req[2] }' "$LOG_FILE" | top5

echo
echo "Top 5 response status codes:"
awk -F'"' '{ split($3, res, " "); if (res[1] ~ /^[0-9]{3}$/) print res[1] }' "$LOG_FILE" | top5

echo
echo "Top 5 user agents:"
awk -F'"' '$6 != "" { print $6 }' "$LOG_FILE" | top5
