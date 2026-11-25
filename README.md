# Assignment 1: Linux Shell Scripting and Git

## Files

- `sysinfo.sh`: Prints hostname, current date and time, logged-in user, disk usage of `/`, memory usage, and the top 5 processes by memory. Also saves the output to a date-stamped file (`sysinfo_YYYY-MM-DD.log`).
- `log_report.sh`: Takes an HTTP access log file as an argument and prints total requests, 404 error count, and top 3 IP addresses. Prints a usage message if no file is provided.
- `sample_access.log`: Sample HTTP access log in Combined Log Format (created for testing and demonstration, as the sample log was omitted from the assignment PDF).

## How to Run

Make both scripts executable (already set in Git):

```bash
chmod +x sysinfo.sh log_report.sh
```

Run `sysinfo.sh`:

```bash
./sysinfo.sh
```

Run `log_report.sh`:

```bash
./log_report.sh sample_access.log
```

## Sample Output

### `./sysinfo.sh`

```text
========================================
System Information Report
========================================
Hostname       : HARSH
Date & Time    : 2026-11-25 19:04:37 UTC
Logged-in User : harsh

--- Disk Usage of / ---
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdc       1007G  2.5G  954G   1% /

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           7.6Gi       627Mi       7.0Gi       3.0Mi       268Mi       7.0Gi
Swap:          2.0Gi          0B       2.0Gi

--- Top 5 Processes by Memory ---
    PID USER     %MEM %CPU COMMAND
    195 root      0.4 12.1 snapd
    235 root      0.2 10.6 unattended-upgr
    200 root      0.2  7.5 wsl-pro-service
     57 root      0.2  7.5 systemd-journal
    360 root      0.1 84.6 landscape-sysin
========================================
Report saved to: sysinfo_2026-11-25.log
```

### `./log_report.sh sample_access.log`

```text
========================================
Log Report: sample_access.log
========================================
Total Requests : 15
404 Errors     : 4

--- Top 3 IP Addresses ---
  192.168.1.10       (5 requests)
  192.168.1.15       (4 requests)
  10.0.0.5           (3 requests)
========================================
```

### `./log_report.sh` (without arguments)

```text
Error: No log file specified.
Usage: ./log_report.sh <log_file>
Analyzes an HTTP access log file and prints request summary, 404 count, and top 3 IPs.
```

## Bonus: Hourly Cron Job

To run `sysinfo.sh` every hour via `cron`, open `crontab -e` and add:

```cron
0 * * * * cd /path/to/assignment1 && /path/to/assignment1/sysinfo.sh >/dev/null 2>&1
```

## Pushing to GitHub

This folder is initialized as a Git repository. To push to a public GitHub repository:

```bash
git remote add origin https://github.com/<your-username>/<your-repo>.git
git branch -M main
git push -u origin main
```
