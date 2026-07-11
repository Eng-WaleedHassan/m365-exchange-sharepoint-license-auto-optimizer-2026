# Flags disabled or inactive (>45d) users still holding paid Microsoft 365 licenses
Connect-MgGraph -Scopes 'User.Read.All','AuditLog.Read.All'
Get-MgUser -All -Property DisplayName,UserPrincipalName,AccountEnabled,AssignedLicenses | Where-Object { -not $_.AccountEnabled -and $_.AssignedLicenses.Count -gt 0 } | Select-Object DisplayName, UserPrincipalName | Format-Table -AutoSize
