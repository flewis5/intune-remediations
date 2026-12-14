<#
.SYNOPSIS
    Shows the user a friendly notification asking them to restart.
.DESCRIPTION
    Never forces a restart. Uses a Windows toast notification.
#>

$Title   = "Time for a restart"
$Message = "Your device hasn't restarted in over a week. Please save your work and restart today so updates can finish."

try {
    [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
    [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime] | Out-Null

    $xml = @"
<toast scenario="reminder">
  <visual>
    <binding template="ToastGeneric">
      <text>$Title</text>
      <text>$Message</text>
    </binding>
  </visual>
  <actions>
    <action content="OK" arguments="dismiss" activationType="system"/>
  </actions>
</toast>
"@

    $doc = New-Object Windows.Data.Xml.Dom.XmlDocument
    $doc.LoadXml($xml)
    $toast = [Windows.UI.Notifications.ToastNotification]::new($doc)

    # Use PowerShell's app ID so the toast shows without registering a custom app
    $appId = '{1AC14E77-02E7-4E5D-B744-2EB1AE5198B7}\WindowsPowerShell\v1.0\powershell.exe'
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($appId).Show($toast)

    Write-Output "Restart reminder shown to user"
    exit 0
}
catch {
    Write-Output "Could not show notification: $($_.Exception.Message)"
    exit 1
}
