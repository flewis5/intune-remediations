# Windows Update service stopped

## The problem
If the update services are disabled, the device stops getting security patches and quietly falls out of compliance.

## Why it happens
"Optimiser" tools, old scripts, or a user trying to stop updates disable the services.

## What the scripts do
- **Detect** checks that Windows Update, BITS, Update Orchestrator and Cryptographic Services are not disabled.
- **Remediate** sets any disabled ones back to the Windows default start type and starts them.

## Settings
- Run as: **System**
- 64-bit PowerShell: **Yes**
- Schedule: **Daily**

## What can go wrong
If something keeps disabling the services again, the fix will keep running every day. Check the log, then find and remove the tool causing it.
