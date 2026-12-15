# Bash scripts

Small tools for jobs that come up on a server. Make one runnable with `chmod +x script.sh`.

## Logs
| Script | What it does | Run it like |
|---|---|---|
| `logreport.sh` | **Capstone:** a report on any log (line count, top 3 IPs, who ran it and when) | `./logreport.sh access.log > report.txt` |
| `topip.sh` | Ranks the IPs in a log by number of requests | `./topip.sh access.log` |
| `alllogs.sh` | Runs `topip.sh` on every log in a folder, skipping the noisy one (needs `topip.sh` on your PATH) | `./alllogs.sh` |

## Built from tickets
Each one starts as a plain-English request, and I work out which tools it needs.

| Script | What it does | Run it like |
|---|---|---|
| `logcount.sh` | Counts the lines in a file | `./logcount.sh app.log` |
| `mkproject.sh` | Sets up a new project folder with scripts, logs and a README | `./mkproject.sh myapp` |
| `dnscheck.sh` | Says whether a domain resolves, and to which IP | `./dnscheck.sh google.com` |
| `bigfile.sh` | Says BIG or small: is a file over 100 lines? | `./bigfile.sh app.log` |
| `backupfile.sh` | Makes a dated copy of a file before you edit it | `./backupfile.sh app.conf` |

## Other
| Script | What it does | Run it like |
|---|---|---|
| `checklist.sh` | Reads filenames from `files.txt` and checks each one exists | `./checklist.sh` |
| `sysinfo.sh` | Prints your user, home folder, shell and current folder | `./sysinfo.sh` |
| `age.sh` | Input checking: makes sure you typed a number, and handles silly answers | `./age.sh` |

The course's assignment challenges (calculator, permission checker, backup, system monitor) are in [`hub/`](hub).
