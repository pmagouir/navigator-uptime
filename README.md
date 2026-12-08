# navigator-uptime

External uptime check for https://navigator.dccap.org (DC CAP College Navigator).

Every 5 minutes a GitHub Actions job requests `/` and `/student/careers` and fails if either page does not end at a 200 within 20 seconds (one retry after 30 seconds). The check follows redirects (up to 3), because `/` answers 307 and sends visitors to `/student/start`. A failed run emails the repo owner.

The check sends plain requests only. It collects nothing about visitors.

Run it by hand: Actions → Navigator uptime → Run workflow, or `./check.sh` locally (uses GNU `date`).

Note: GitHub turns off scheduled workflows in a public repo after 60 days with no commits. Push a commit, or re-enable the workflow under Actions, before then.

## Keep-alive

GitHub turns off scheduled workflows after 60 days without repo activity. The `keepalive` job runs on the 1st of each month (and on any manual run) and re-enables the workflow through the API. Added 2026-12-08.
