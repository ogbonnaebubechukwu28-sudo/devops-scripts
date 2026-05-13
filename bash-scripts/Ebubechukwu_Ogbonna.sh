#!/bin/bash

# Variables
USERNAME=$(whoami)
DATE=$(date)

# Output file
REPORT="report_boobae.txt"

# Start report
echo "===== SYSTEM AUDIT REPORT =====" > $REPORT
echo "User: $USERNAME" >> $REPORT
echo "Date: $DATE" >> $REPORT
echo "" >> $REPORT

# Check disk usage
DISK=$(df / | grep / | awk '{print $5}' | sed 's/%//')
echo "Disk Usage: $DISK%" >> $REPORT

if [ $DISK -gt 80 ]; then
	echo "WARNING: Disk usage is above 80%!" >> $REPORT
else
	echo "Disk usage is ok." >> $REPORT
fi

echo "" >> $REPORT

# Check if /tmp/backup exists
if [ -d /tmp/backup ]; then
	echo "/tmp/backup already exists." >> $REPORT
else
	mkdir /tmp/backup
	echo "/tmp/backup did not exist. It has been created." >> $REPORT
fi

echo "" >> $REPORT
echo "===== END OF REPORT =====" >> $REPORT

# Display the report
cat $REPORT
