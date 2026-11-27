# Assignment 1: Linux Shell Scripting and Git

## Files
- `sysinfo.sh`: Prints hostname, current date/time, logged-in user, `/` disk usage, memory usage, and the top 5 processes by memory. Also saves output to `sysinfo_YYYY-MM-DD.log`.
- `log_report.sh`: Analyzes an access log file and prints total requests, 404 error count, and the top 3 IP addresses. Includes a usage check when no file argument is provided.
- `sample_access.log`: Sample web server access log for testing `log_report.sh`.

## Setup

Make both scripts executable:

```bash
chmod +x sysinfo.sh log_report.sh
```

## How to Run

### 1. System Info Script
```bash
./sysinfo.sh
```

**Sample Output:**
```text
<!-- ========================================
System Information Report
========================================
Hostname       : THEARYANPC
Date & Time    : 2026-11-27 11:16:50 UTC
Logged-in User : aryan

--- Disk Usage of / ---
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.8G  954G   1% /

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           7.6Gi       590Mi       6.8Gi       4.2Mi       425Mi       7.0Gi
Swap:          2.0Gi          0B       2.0Gi

--- Top 5 Processes by Memory ---
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root        1029  0.0  0.5 2055280 42520 ?       Ssl  11:12   0:00 /usr/bin/dockerd -H fd:// --containerd=/run/containerd/containerd.sock
root         908  0.2  0.4 1941200 33348 ?       Ssl  11:12   0:00 /usr/bin/containerd
root         244  0.0  0.4 123460 32648 ?        Ssl  11:09   0:00 /usr/bin/python3 /usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal
root         161  0.0  0.3  44096 29612 ?        Ss   11:09   0:00 /usr/bin/python3 /usr/bin/networkd-dispatcher --run-startup-triggers
root         527  0.0  0.2 340156 22348 ?        Ssl  11:10   0:00 /usr/libexec/packagekitd

Saved report to: /home/aryan/devops-assignments/assignment-1-linux-git/sysinfo_2026-11-27.log -->
```

### 2. Log Report Script
```bash
./log_report.sh sample_access.log
```

Testing missing argument (usage message):
```bash
./log_report.sh
```

**Sample Output:**
```text
<!-- ========================================
Log Analysis Report: sample_access.log
========================================
Total Requests : 10
404 Errors     : 4

Top 3 IP Addresses:
  192.168.1.10       4 requests
  10.0.0.5           3 requests
  172.16.0.22        2 requests
======================================== -->
```

## Bonus: Hourly Cron Job
To run `sysinfo.sh` every hour and log to a date-named file, open your crontab with `crontab -e` and add:

```cron
0 * * * * /absolute/path/to/assignment-1-linux-git/sysinfo.sh >/dev/null 2>&1
```
