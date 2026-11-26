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
<!-- Replace with your actual output after running ./sysinfo.sh -->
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
<!-- Replace with your actual output after running ./log_report.sh sample_access.log -->
```

## Bonus: Hourly Cron Job
To run `sysinfo.sh` every hour and log to a date-named file, open your crontab with `crontab -e` and add:

```cron
0 * * * * /absolute/path/to/assignment-1-linux-git/sysinfo.sh >/dev/null 2>&1
```
