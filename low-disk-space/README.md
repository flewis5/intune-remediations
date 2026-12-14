# Low disk space

## The problem
When C: fills up, Windows updates fail, apps crash and the device slows down. It's one of the most common tickets on any service desk.

## Why it happens
Temp files, old update downloads and a full Recycle Bin build up over months and nobody clears them.

## What the scripts do
- **Detect** checks free space on the system drive. Under 10 GB counts as a problem. Change `$ThresholdGB` to suit you.
- **Remediate** clears Windows temp, every user's temp folder, the Windows Update download cache and the Recycle Bin, then logs how much space it recovered.

It never touches Documents, Desktop, Downloads or OneDrive.

## Settings
- Run as: **System**
- 64-bit PowerShell: **Yes**
- Schedule: **Daily**

## What can go wrong
If the device is still low after this runs, the space is being used by something else (large user files, an old Windows.old folder, or a big app). That needs a person to look at it.
