# Pending reboot

## The problem
Lots of "my laptop is slow" and "updates won't install" tickets are fixed by a restart. Many people just close the lid for weeks.

## Why it happens
Fast Startup and sleep mean a device can go weeks without a real restart, so updates sit half installed.

## What the scripts do
- **Detect** checks when the device last booted. Over 7 days counts as a problem. Change `$MaxDaysSinceBoot` to suit you.
- **Remediate** shows the user a friendly Windows notification asking them to restart. It **never** forces a restart, so nobody loses work.

## Settings
- Run as: **logged-on user** (needed to show the notification)
- 64-bit PowerShell: **Yes**
- Schedule: **Daily**

## What can go wrong
Nothing shows if nobody is signed in, which is fine: detection will pick it up again the next day.
