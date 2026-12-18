# Operating Systems Lab Notes

## Core Bash commands

```bash
pwd
ls -la
mkdir -p ~/Project_Hub/{Design,Backend,Testing,Docs}
find ~/Project_Hub -maxdepth 2 -type d
cat ~/Project_Hub/Design/wireframes.txt
cp source destination
mv old_name new_name
grep -rnH -i "test" ~/Project_Hub --include="*.txt"
find ~/Project_Hub -type f -empty -print
find ~/Project_Hub -type f -printf '%s %p\\n' | sort -nr | head -n 1
wc -l -w -m ~/Project_Hub/Design/wireframes.txt
```

## Users and permissions (manual/instructor-approved)

```bash
whoami
id
groups
getent group DevTeam
sudo groupadd DevTeam
sudo usermod -aG DevTeam YOUR_USERNAME
chmod 750 ~/Project_Hub/Backend
sudo chgrp DevTeam ~/Project_Hub/Backend/api_notes.txt
find ~/Project_Hub -type f -exec ls -l {} \\\;
```

Replace `YOUR_USERNAME` with the instructor-approved existing account. Do not run account administration commands unless authorized. `chmod` examples in the setup script operate only on the lab project.

## Storage inspection only

```bash
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
lsblk -f
sudo blkid
findmnt
df -hT
findmnt -o SOURCE,TARGET,FSTYPE
findmnt -no SOURCE,TARGET,OPTIONS /
```

Do not format, repartition, mount, or unmount disks for this lab. Device names and UUIDs vary by machine.

## CPU scheduling results

Formulas: `TAT = CT - Arrival`; `WT = TAT - Burst`.

| Practice set | FCFS average WT | FCFS average TAT | SJF average WT | SJF average TAT |
|---|---:|---:|---:|---:|
| A | 6.83 | 10.67 | 4.33 | 8.17 |
| B | 6.80 | 10.80 | 5.80 | 9.80 |
| C | 3.00 | 5.40 | 2.60 | 5.00 |

SJF is non-preemptive here: choose the shortest burst among processes already available whenever the CPU becomes free. Resolve equal bursts by earlier arrival, then listed order.

## Process monitoring

```bash
ps -ef
ps aux --sort=-%mem | head
nice -n 15 sleep 600 &
PID=$!
ps -o pid,pri,ni,cmd -p "$PID"
renice 10 -p "$PID"
kill "$PID"
```

Only renice or terminate processes you started for this lab. The included `process_demo.sh` safely manages its own demo processes.

## Concept reminders

- Absolute paths start at `/`; relative paths start from the current directory.
- `cp` copies; `mv` moves or renames.
- `>` overwrites; `>>` appends.
- `find` searches filesystem entries; `grep` searches file contents.
- Primary group is the default group; supplementary groups add memberships.
- `chmod` changes permissions; `chown` changes ownership; `chgrp` changes group ownership.
- `r=4`, `w=2`, `x=1`; `750` is `rwxr-x---`.
- A partition is a logical disk division; a filesystem organizes stored files.
- Mounting attaches a filesystem to the directory tree; `ro` is read-only and `rw` is read-write.
- A program is stored instructions; a process is a running instance; PID identifies a process.
- Nice values range from -20 to 19; lower values are more favored for CPU scheduling.
