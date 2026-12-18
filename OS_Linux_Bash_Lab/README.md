# Operating Systems Lab — Bash / Linux Shell

**Language:** Bash / Shell  
**Platform:** Ubuntu Linux or WSL  
**Terminal:** Linux Terminal  

This repository follows the supplied Operating Systems lab and uses Bash/Linux commands only. No Python or PowerShell is required.

## Quick start

```bash
unzip OS_Linux_Bash_Lab.zip
cd OS_Linux_Bash_Lab
chmod +x scripts/*.sh
./scripts/setup_project.sh
./scripts/inspect_project.sh
./scripts/process_demo.sh
```

The setup script creates `~/Project_Hub` and demonstrates the required directory and file operations. Re-running it recreates the starter files; review the script before running if you already have work in that folder.

## Scripts

- `scripts/setup_project.sh` — creates the project tree, sample text files, backup/copy/move/rename examples, and permission demonstrations.
- `scripts/inspect_project.sh` — searches text files, displays head/tail output, finds empty/largest files, and reports disk/process information.
- `scripts/process_demo.sh` — starts only its own harmless `sleep` jobs, demonstrates `nice`/`renice`, and cleans them up on exit.
- `docs/lab-notes.md` — command reference, scheduling results, and concept-check notes from the lab.

## Safety notes

- User/group administration (`groupadd`, `usermod`, `chgrp`) is documented but not automatically run. It requires instructor-approved usernames and often `sudo`.
- Disk commands are inspection-only. Do not format, repartition, mount, or unmount disks for this lab.
- Process demo terminates only the `sleep` processes it starts.
- Permission examples affect only files inside `~/Project_Hub`.

## GitHub language detection

GitHub detects this repository as **Shell** because its executable source files use the `.sh` extension and contain Bash syntax.
