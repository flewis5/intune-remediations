# Defender signatures out of date

## The problem
Old antivirus signatures mean the device can't recognise new threats. It also makes the device non-compliant, which can block access to company apps through Conditional Access.

## Why it happens
Devices that are often offline, on a VPN, or where the update service has stalled fall behind.

## What the scripts do
- **Detect** checks how old the Defender signatures are. Over 2 days counts as a problem. Change `$MaxAgeDays` to suit you.
- **Remediate** runs a signature update, and if that fails, tries again straight from Microsoft Update.

## Settings
- Run as: **System**
- 64-bit PowerShell: **Yes**
- Schedule: **Daily**

## What can go wrong
If the device uses another antivirus product, Defender may be in passive mode and detection will report a failure. Exclude those devices from the assignment.
