# Sécuriser TLS
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Installer module
Install-Module AutopilotOOBE -Force -Confirm:$false

# Config
$Config = @{
    Title                         = 'Victoria - Enregistrement Autopilot'
    GroupTag                      = 'Numero ticket de deploiement'
    AddToGroup                    = 'Autopilot'
    AssignedComputerNameExample   = "Inscrire l'asset tag"
    AssignedUserExample           = 'Indiquer e-mail futur utilisateur si dispo'
    Assign                        = @{
        IsPresent = $true
    }
    Disabled                      = @('Assign','AddToGroup')
}

$Folder = 'C:\ProgramData\OSDeploy'
$File   = Join-Path $Folder 'OSDeploy.AutopilotOOBE.json'

if (!(Test-Path $Folder)) {
    New-Item -Path $Folder -ItemType Directory -Force | Out-Null
}

$Config | ConvertTo-Json -Depth 5 | Out-File -FilePath $File -Encoding ascii -Force

# Lancer
Start-AutopilotOOBE
