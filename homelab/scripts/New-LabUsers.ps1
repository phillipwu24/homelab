<#
.SYNOPSIS
    Creates Active Directory users from a CSV file.
.EXAMPLE
    .\New-LabUsers.ps1 -CsvPath .\users.csv
.NOTES
    CSV columns: FirstName,LastName,Department
    Run on the domain controller with the ActiveDirectory module.
#>
param(
    [Parameter(Mandatory)] [string] $CsvPath,
    [string] $Domain = "lab.contoso.local",
    [string] $BaseOU = "OU=Users,OU=Contoso,DC=lab,DC=contoso,DC=local"
)

Import-Module ActiveDirectory
$password = Read-Host "Initial password for new users" -AsSecureString

Import-Csv $CsvPath | ForEach-Object {
    $sam = ($_.FirstName.Substring(0,1) + $_.LastName).ToLower()
    $ou  = "OU=$($_.Department),$BaseOU"

    if (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) {
        Write-Warning "$sam already exists, skipping"
        return
    }

    New-ADUser -Name "$($_.FirstName) $($_.LastName)" `
        -GivenName $_.FirstName -Surname $_.LastName `
        -SamAccountName $sam -UserPrincipalName "$sam@$Domain" `
        -Department $_.Department -Path $ou `
        -AccountPassword $password -ChangePasswordAtLogon $true -Enabled $true

    Write-Host "Created $sam in $($_.Department)"
}
