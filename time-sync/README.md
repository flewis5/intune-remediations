# Time out of sync

## The problem
If a device's clock is a few minutes out, sign-in can fail, MFA codes are rejected and certificates look invalid. Users just see "something went wrong".

## Why it happens
The Windows Time service stops, or the device has been asleep or offline for a long time.

## What the scripts do
- **Detect** checks the Windows Time service is running and has synced in the last 24 hours.
- **Remediate** sets the service to start automatically, restarts it and forces a resync.

## Settings
- Run as: **System**
- 64-bit PowerShell: **Yes**
- Schedule: **Daily**

## What can go wrong
The detection reads the English output of `w32tm`. On devices with another display language, adjust the `Last Successful Sync Time` match.
