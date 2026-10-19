#!/usr/bin/env bash
# Black-box uptime check for navigator.dccap.org.
# Plain GET requests with no cookies, no headers beyond curl's defaults, and nothing that identifies a visitor.
# Exit 1 (the run fails and GitHub emails the repo owner) when a page is down.
set -u
BASE="https://navigator.dccap.org"
PATHS=("/" "/student/careers")
# The front page answers 307 and sends visitors to /student/start, so follow
# redirects (at most 3) and judge the page the visitor lands on. Only a final
# 200 counts as up. (The launch-day 401 allowance ended 2026-10-16 and is gone.)
fail=0
for p in "${PATHS[@]}"; do
  for attempt in 1 2; do
    out=$(curl -s -L --max-redirs 3 -o /dev/null -w "%{http_code} %{time_total} %{url_effective}" --max-time 20 "$BASE$p")
    read -r code secs final <<<"$out"
    if [ "$code" = "200" ]; then
      echo "UP   $p -> $final  http=$code  ${secs}s"; break
    fi
    if [ "$attempt" = "1" ]; then echo "retry $p -> $final  http=$code  ${secs}s"; sleep 30; else
      echo "DOWN $p -> $final  http=$code  ${secs}s"; fail=1; fi
  done
done
exit $fail
