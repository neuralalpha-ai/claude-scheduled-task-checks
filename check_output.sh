#!/usr/bin/env bash
# check_output.sh FILE MAX_AGE_MIN [MIN_BYTES]
# Exit 0 = ok, 1 = needs a look, 2 = bad arguments.
set -u
usage() { echo "usage: $0 FILE MAX_AGE_MIN [MIN_BYTES]" >&2; exit 2; }
file=${1:-}; max_age_min=${2:-}; min_bytes=${3:-20}
[ -n "$file" ] || usage
case "$max_age_min" in ''|*[!0-9]*) usage;; esac
case "$min_bytes"   in ''|*[!0-9]*) usage;; esac

if [ -e "$file" ] && [ ! -f "$file" ]; then echo "NOT A FILE: $file"; exit 1; fi
if [ ! -f "$file" ]; then echo "MISSING: $file"; exit 1; fi
if [ ! -r "$file" ]; then echo "UNREADABLE: $file"; exit 1; fi

# GNU stat first, BSD/macOS stat as a fallback (the fallback is untested)
mtime=$(stat -c %Y -- "$file" 2>/dev/null || stat -f %m -- "$file")
size=$(wc -c < "$file" | tr -d ' ')
age_min=$(( ( $(date +%s) - mtime ) / 60 ))

if [ "$age_min" -lt 0 ]; then echo "FUTURE TIMESTAMP: $file (check the clock)"; exit 1; fi
if [ "$age_min" -gt "$max_age_min" ]; then echo "STALE: $file is ${age_min} min old (limit ${max_age_min})"; exit 1; fi

last=$(grep -av '^[[:space:]]*$' -- "$file" | tail -n 1 | tr -d '\r' | sed 's/[[:space:]]*$//')
case "$last" in
  "NOTHING TO DO") echo "OK: $file (NOTHING TO DO, ${age_min} min old)"; exit 0;;
  DONE)
    if [ "$size" -lt "$min_bytes" ]; then echo "TOO SMALL: $file says DONE but is ${size} bytes (min ${min_bytes})"; exit 1; fi
    echo "OK: $file (DONE, ${age_min} min old, ${size} bytes)"; exit 0;;
  "BLOCKED BY "*) echo "BLOCKED: ${last:0:80}"; exit 1;;
  *) echo "NO END LINE: last line is '${last:0:60}'"; exit 1;;
esac
