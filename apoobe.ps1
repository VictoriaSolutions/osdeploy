# Activation TLS
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Débloquer l'exécution des scripts pour la session en cours
Set-ExecutionPolicy Bypass -Scope Process -Force

# Installer NuGet
if (-not (Get-PackageProvider -Name NuGet -ErrorAction SilentlyContinue)) {
    Install-PackageProvider -Name NuGet -Force -Scope AllUsers | Out-Null
}

# Faire confiance à PSGallery
Set-PSRepository -Name PSGallery -InstallationPolicy Trusted

# Installer module AutopilotOOBE
Install-Module AutopilotOOBE -Force -Confirm:$false -ErrorAction Stop

# Importer explicitement le module
Import-Module AutopilotOOBE -Force -ErrorAction Stop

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

# Chemin config
$Folder = 'C:\ProgramData\OSDeploy'
$File   = Join-Path $Folder 'OSDeploy.AutopilotOOBE.json'

if (!(Test-Path $Folder)) {
    New-Item -Path $Folder -ItemType Directory -Force | Out-Null
}

# Écriture JSON
$Config | ConvertTo-Json -Depth 5 | Out-File -FilePath $File -Encoding ascii -Force

# Lancer AutopilotOOBE
Start-AutopilotOOBE
