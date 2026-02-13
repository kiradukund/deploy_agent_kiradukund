#!/bin/bash
# script made by kiradukund for ALU linux exam

# this function runs if someone stops the script
cleanup() {
    echo ""
    echo "you stopped the script, cleaning up now"

    tar -czf "attendance_tracker_${project_name}_archive.tar.gz" "attendance_tracker_$project_name"
    echo "saved everything to a tar file"

    rm -rf "attendance_tracker_$project_name"
    echo "deleted the unfinished folder"

    exit 1
}

# catch ctrl+c signal
trap cleanup SIGINT

# first thing - get the name from user
echo "what do you want to call this project?"
read project_name

# just showing user what name they picked
echo "ok making attendance_tracker_$project_name now"

# now i make the folders
mkdir "attendance_tracker_$project_name"
mkdir "attendance_tracker_$project_name/Helpers"
mkdir "attendance_tracker_$project_name/reports"

# now the files inside those folders
touch "attendance_tracker_$project_name/attendance_checker.py"
touch "attendance_tracker_$project_name/Helpers/assets.csv"
touch "attendance_tracker_$project_name/Helpers/config.json"
touch "attendance_tracker_$project_name/reports/reports.log"

echo "folders and files are done"

# putting the python code inside the py file
cat << 'EOF' > "attendance_tracker_$project_name/attendance_checker.py"
import csv
import json
import os
from datetime import datetime

def run_attendance_check():
    # Load Config
    with open('Helpers/config.json', 'r') as f:
        config = json.load(f)

    # Archive old reports.log if it exists
    if os.path.exists('reports/reports.log'):
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        os.rename('reports/reports.log', f'reports/reports_{timestamp}.log.archive')

    # Process Data
    with open('Helpers/assets.csv', mode='r') as f, open('reports/reports.log', 'w') as log:
        reader = csv.DictReader(f)
        total_sessions = config['total_sessions']

        log.write(f"--- Attendance Report Run: {datetime.now()} ----\n")

        for row in reader:
            name = row['Names']
            email = row['Email']
            attended = int(row['Attendance Count'])

            attendance_pct = (attended / total_sessions) * 100

            message = ""
            if attendance_pct < config['thresholds']['failure']:
                message = f"URGENT: {name}, your attendance is {attendance_pct:.1f}%. You will fail this class."
            elif attendance_pct < config['thresholds']['warning']:
                message = f"WARNING: {name}, your attendance is {attendance_pct:.1f}%. Please be careful."

            if message:
                if config['run_mode'] == "live":
                    log.write(f"[{datetime.now()}] ALERT SENT TO {email}: {message}\n")
                    print(f"Logged alert for {name}")
                else:
                    print(f"[DRY RUN] Email to {email}: {message}")

if __name__ == "__main__":
    run_attendance_check()
EOF

# now adding the csv data
cat << 'EOF' > "attendance_tracker_$project_name/Helpers/assets.csv"
Email,Names,Attendance Count,Absence Count
alice@example.com,Alice Johnson,14,1
bob@example.com,Bob Smith,7,8
charlie@example.com,Charlie Davis,4,11
diana@example.com,Diana Prince,15,0
EOF

# the config file with the thresholds
cat << 'EOF' > "attendance_tracker_$project_name/Helpers/config.json"
{
    "thresholds": {
        "warning": 75,
        "failure": 50
    },
    "run_mode": "live",
    "total_sessions": 15
}
EOF

# empty log file to start
cat << 'EOF' > "attendance_tracker_$project_name/reports/reports.log"
=== Attendance Tracking Log ===
System initialized: 2026-02-10
Ready to track student attendance.
EOF

# asking user if they want to change the percentages
echo "do you want to change warning and failure percentages? yes or no"
read answer

if [ "$answer" = "yes" ]; then
    echo "type the warning percentage (currently 75)"
    read warn_num
    echo "type the failure percentage (currently 50)"
    read fail_num

    sed -i "s/\"warning\": 75/\"warning\": $warn_num/" "attendance_tracker_$project_name/Helpers/config.json"
    sed -i "s/\"failure\": 50/\"failure\": $fail_num/" "attendance_tracker_$project_name/Helpers/config.json"

    echo "ok i updated the config file"
else
    echo "ok leaving it as 75 and 50"
fi

# checking if python3 is there
echo ""
echo "checking if python3 is installed..."

if command -v python3 &> /dev/null; then
    echo "python3 is installed"
else
    echo "python3 is not installed, you need it to run the checker"
fi

# done!
echo ""
echo "finished! your project is in attendance_tracker_$project_name"
