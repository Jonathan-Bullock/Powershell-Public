# Powershell-Public

Sanitized public PowerShell automation library maintained by **JO-LABS, LLC** and showcased at [jo-labs.net/projects/powershell-public/](https://jo-labs.net/projects/powershell-public/).

## Categories (`95` Scripts)

| Folder | Scripts | Focus |
| --- | ---: | --- |
| `Networking-DNS/` | 40 | Packet loss checks, custom speed test, early NetDiag V10 builds, DNS monitors, DHCP resets, SNMP probes, port scans, VPN profile checks |
| `Datto-RMM/` | 19 | RMM monitors, ping & uptime monitors, AV/EDR deployment checks, and endpoint UDF sync scripts |
| `Windows-Admin/` | 14 | Event Log sign-in audits, SMB shares, printer & display inventory, TPM & SKU checks, lock-screen propagation, and `ps2exe` compile notes |
| `Security/` | 9 | Defender status score UDFs, Huntress syslog port checks, SentinelOne run management, M365 MFA checks, and EICAR AV testing |
| `Files-Logs/` | 9 | CSV aggregation, date-based file grouping, filename length scanning, disk-space logging, log trimming, screen logging, and random character helpers |
| `SMTP-Rollout/` | 4 | Authenticated SMTP client testers, CSV notifications, and probabilistic phased-rollout scheduling |

## Security & Placeholders

All environment-specific credentials, tokens, emails, and internal targets have been replaced with environment variables (`$env:usrS1Token`, `$env:token`), interactive `Get-Credential` prompts, or placeholder strings (`<NVR_IP_OR_HOST>`, `<PRINTER_IP>`, `<SNMP_COMMUNITY>`, `example.com`). Review and populate placeholders before running in your environment.
