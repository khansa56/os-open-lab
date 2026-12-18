#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${HOME}/Project_Hub"

mkdir -p "$PROJECT_DIR"/{Design,Backend,Testing,Docs}
cd "$PROJECT_DIR"

cat > Design/wireframes.txt <<'TEXT'
Login page contains email and password fields.
Dashboard displays monthly expense summaries.
Navigation menu links to profile and reports.
TEXT

cat > Backend/api_notes.txt <<'TEXT'
The API uses REST endpoints.
Authentication requires a valid access token.
Expense records are stored with date and amount.
TEXT

printf 'Verify successful login.\nCheck invalid password handling.\nConfirm dashboard totals.\n' > Testing/test_cases.txt
printf 'Project: Expense Tracker\nPurpose: Record and manage daily expenses.\nStatus: Initial documentation.\n' > Docs/readme.txt

# Required file operations
printf 'The design must support mobile screens.\n' >> Design/wireframes.txt
cp Design/wireframes.txt Docs/
cp Backend/api_notes.txt Backend/api_notes.txt.bak
mv Docs/wireframes.txt Testing/
mv Docs/readme.txt Docs/project_readme.txt
touch Docs/empty_file.txt

# Permission examples apply only to the lab's own files/directories.
chmod 750 Backend
chmod 600 Backend/api_notes.txt
chmod 644 Backend/api_notes.txt
chmod 400 Backend/api_notes.txt
chmod 755 Backend/api_notes.txt

printf 'Project created at: %s\n' "$PROJECT_DIR"
printf '\nDirectory tree:\n'
find "$PROJECT_DIR" -maxdepth 2 -print | sort
printf '\nText file line counts:\n'
wc -l Design/wireframes.txt Backend/api_notes.txt Testing/test_cases.txt Docs/project_readme.txt
printf '\nPermissions:\n'
stat -c '%A %a %n' Backend Backend/api_notes.txt
