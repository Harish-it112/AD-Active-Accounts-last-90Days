# Limit date
$LimitDate = Get-Date "01-01-2026"

# Fetch active users from Jan2026
$activeUsers = Get-ADUser -Filter "(Name -like '*NPI / TEPS*' -or  Name -like '*NPI / TELC*') -and SamAccountName -like '*.npiuser'" -Properties enabled, LastLogonDate |
    Where-Object { $_.LastLogonDate -gt $LimitDate -and $_.Enabled -eq $true }
# Display output
#Write-Host "Inactive Users (Not logged in for $Days days):" -ForegroundColor Cyan
#$InactiveUsers | Select Name, SamAccountName, LastLogonDate

#export to excel
$datapath = "D:\Test3\activeaccounts1.xlsx"
$activeUsers | Select-Object Name, SamAccountName, Enabled, LastLogonDate | Export-Excel -Path $datapath -AutoSize -BoldTopRow

Write-Host "Active Accounts after Jan 2026 exported to $datapath" -ForegroundColor Green