#Install the powershell to exe compiler
Install-Module -Name ps2exe -Scope CurrentUser
Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Force
Import-Module ps2exe

Invoke-ps2exe -inputFile "C:\Users\jonat\OneDrive\Archived data files\Documents\GitHub\Net-Diag\NetDiag-V15.3.ps1" -outputFile "C:\Users\jonat\OneDrive\Archived data files\Documents\GitHub\Net-Diag\NetDiag-V15.3.exe" -noConsole

Set-ExecutionPolicy -ExecutionPolicy restricted -Force