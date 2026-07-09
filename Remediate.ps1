<#
.SYNOPSIS
    Remediation script for Uptime Reminder.
.DESCRIPTION
    Remediates the uptime by checking the uptime and if it is greater than 14 days, it will prompt the user to restart the computer.
#>

$uptimeDays = [math]::Round(((Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime).TotalDays, 1)

$AppId = 'Microsoft.Windows.Explorer'

$Template = @"
<toast>
  <visual>
    <binding template="ToastGeneric">
      <text>Neustart empfohlen</text>
      <text>Gerät läuft seit $uptimeDays Tagen ohne Neustart. Bitte starte es zeitnah neu, um Updates und Performance sicherzustellen.</text>
    </binding>
  </visual>
</toast>
"@

try {
    [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
    [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom, ContentType = WindowsRuntime] | Out-Null

    $xml = New-Object Windows.Data.Xml.Dom.XmlDocument
    $xml.LoadXml($Template)

    $toast = [Windows.UI.Notifications.ToastNotification]::new($xml)
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($AppId).Show($toast)
    exit 0
} catch {
    Write-Error "Failed to show toast notification: $_"
    exit 1
}
exit 0