Import-Module ActiveDirectory

$users = Import-Csv -Path "C:\ADLab\users.csv"

foreach ($user in $users) {
    $fullName   = "$($user.FirstName) $($user.LastName)"
    $upn        = "$($user.Username)@corp.internal"
    $ouPath     = "OU=$($user.Department),OU=Corp-Departments,DC=corp,DC=internal"
    $groupName  = "GRP-$($user.Department)"
    $securePass = ConvertTo-SecureString $user.Password -AsPlainText -Force

    New-ADUser `
        -Name $fullName `
        -GivenName $user.FirstName `
        -Surname $user.LastName `
        -SamAccountName $user.Username `
        -UserPrincipalName $upn `
        -Path $ouPath `
        -AccountPassword $securePass `
        -Enabled $true `
        -ChangePasswordAtLogon $true

    Add-ADGroupMember -Identity $groupName -Members $user.Username

    Write-Host "Created $($user.Username) in $($user.Department) and added to $groupName" -ForegroundColor Green
}