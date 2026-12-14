# Intune Remediation Scripts

Everyday Windows fixes for Microsoft Intune, written so anyone in IT can read them, understand them and use them, whether you're on 1st line or already managing devices.

Each fix is a pair of scripts:

- **Detect** checks whether there's a problem. Exit code `1` means a problem was found, so Intune runs the fix. Exit code `0` means the device is fine.
- **Remediate** fixes the problem.

## The fixes

| Fix | What it solves | Run as |
|-----|----------------|--------|
| [Low disk space](./low-disk-space) | Clears temp files, the Windows Update cache and the Recycle Bin when C: drops below 10 GB | System |
| [Defender signatures out of date](./defender-signatures) | Forces a Microsoft Defender signature update when they're over 2 days old | System |
| [Time out of sync](./time-sync) | Restarts the time service and resyncs when the clock drifts, which breaks sign-in and MFA | System |
| [Windows Update service stopped](./windows-update-service) | Sets the update services back to their default start types and starts them | System |
| [Pending reboot](./pending-reboot) | Tells the user to restart when a reboot has been waiting over 7 days. Never forces a restart | User |

## How to add one to Intune

1. Go to **Intune admin centre > Devices > Scripts and remediations > Remediations**.
2. Select **Create**, give it a name and upload the `Detect-*.ps1` and `Remediate-*.ps1` files.
3. Set **Run this script using the logged-on credentials** to match the "Run as" column above.
4. Set **Run script in 64-bit PowerShell** to **Yes**.
5. Assign it to a test group first, with a daily schedule.
6. Check results under **Device status** after a day.

Remediations need Windows Enterprise or Education E3/E5 (or equivalent) licences.

## Test before you deploy

You can run any script locally in an admin PowerShell window:

```powershell
.\Detect-LowDiskSpace.ps1
$LASTEXITCODE   # 1 = problem found, 0 = all good
```

Always test on one device, then a small pilot group, before assigning to everyone.

## Logs

Every script writes to `C:\ProgramData\IntuneRemediations\<fix-name>.log`, so you can see exactly what happened on a device.

## Contributing

Got a fix you use every week? Open a pull request with a new folder containing `Detect-*.ps1`, `Remediate-*.ps1` and a `README.md` that explains the problem in plain English.

## Disclaimer

These scripts are provided as they are. Test them in your own environment first.
