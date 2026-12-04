Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create the main form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Network Diagnostics Tool"
$form.Size = New-Object System.Drawing.Size(600, 550)
$form.StartPosition = "CenterScreen"

# Create a text box for output
$outputBox = New-Object System.Windows.Forms.TextBox
$outputBox.Location = New-Object System.Drawing.Point(10, 10)
$outputBox.Size = New-Object System.Drawing.Size(560, 300)
$outputBox.Multiline = $true
$outputBox.ScrollBars = "Vertical"
$outputBox.ReadOnly = $true
$form.Controls.Add($outputBox)

# Create a progress bar
$progressBar = New-Object System.Windows.Forms.ProgressBar
$progressBar.Location = New-Object System.Drawing.Point(10, 320)
$progressBar.Size = New-Object System.Drawing.Size(560, 20)
$progressBar.Minimum = 0
$progressBar.Maximum = 100
$progressBar.Value = 0
$form.Controls.Add($progressBar)

# Create a status label
$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Location = New-Object System.Drawing.Point(10, 350)
$statusLabel.Size = New-Object System.Drawing.Size(560, 20)
$statusLabel.Text = "Status: Idle"
$form.Controls.Add($statusLabel)

# Function to append text to output box
function Write-OutputBox {
    param($Text)
    $outputBox.AppendText("$Text`r`n")
    $outputBox.ScrollToCaret()
}

# Function to update progress bar and status
function Update-Progress {
    param($Value, $StatusText)
    $progressBar.Value = $Value
    $statusLabel.Text = "Status: $StatusText"
    $form.Refresh()
}

# Network Diagnostic Functions
function Test-PhysicalLink {
    Update-Progress 10 "Testing Physical Links..."
    $adapters = Get-NetAdapter | Where-Object { 
        $_.PhysicalMediaType -match "802.11|Ethernet" -and 
        $_.Name -notmatch "Virtual|Loopback|Bluetooth" 
    }
    $result = "Physical Link Test:`r`n"
    $connected = $false
    
    if ($adapters) {
        $result += "Detected Physical Adapters:`r`n"
        foreach ($adapter in $adapters) {
            $status = if ($adapter.Status -eq "Up") { "Connected" } else { "Disconnected" }
            $result += " - $($adapter.Name) ($($adapter.PhysicalMediaType)): $status`r`n"
            if ($adapter.Status -eq "Up") { $connected = $true }
        }
    } else {
        $result += "No physical adapters (Ethernet/Wi-Fi) found.`r`n"
    }
    Write-OutputBox $result
    Update-Progress 20 "Physical Link Test Complete"
    return $connected
}

function Test-LocalGatewayPing {
    Update-Progress 30 "Testing Local Gateway Ping..."
    $physicalConnected = Test-PhysicalLink
    if (-not $physicalConnected) {
        $result = "Local Gateway Ping Test: SKIPPED`r`n - Reason: Physical link is disconnected.`r`n"
        Write-OutputBox $result
        Update-Progress 40 "Local Gateway Test Skipped"
        return $false
    }
    
    $gateways = (Get-NetRoute -DestinationPrefix "0.0.0.0/0").NextHop
    $result = "Local Gateway Ping Test:`r`n"
    $success = $false
    
    foreach ($gateway in $gateways) {
        if ($gateway -and (Test-Connection -ComputerName $gateway -Count 2 -Quiet)) {
            $result += " - Gateway ${gateway}: PASSED`r`n"
            $success = $true
        } else {
            $result += " - Gateway ${gateway}: FAILED`r`n"
        }
    }
    Write-OutputBox $result
    Update-Progress 40 "Local Gateway Test Complete"
    return $success
}

function Test-ISPGatewayPing {
    Update-Progress 50 "Testing ISP Gateway Ping..."
    try {
        $response = Invoke-WebRequest -Uri "https://ipinfo.io/json" -UseBasicParsing | ConvertFrom-Json
        $wanIP = $response.ip
        $isp = $response.org
        $result = "ISP Gateway Ping Test:`r`n"
        $result += " - WAN IP: ${wanIP}`r`n"
        $result += " - ISP: ${isp}`r`n"
        if (Test-Connection -ComputerName $wanIP -Count 2 -Quiet) {
            $result += " - WAN IP Ping: PASSED`r`n"
        } else {
            $result += " - WAN IP Ping: FAILED`r`n"
        }
    } catch {
        $result = "ISP Gateway Ping Test: FAILED`r`nError retrieving ISP information: $_`r`n"
    }
    Write-OutputBox $result
    Update-Progress 60 "ISP Gateway Test Complete"
    return $result.Contains("PASSED")
}

function Test-LocalDNS {
    Update-Progress 70 "Testing Local DNS Resolution..."
    $result = "Local DNS Resolution Test:`r`n"
    $success = $false
    
    # Test localhost
    try {
        $localHost = [System.Net.Dns]::GetHostByName("localhost")
        if ($localHost) {
            $result += " - localhost resolution: PASSED`r`n"
            $success = $true
        } else {
            $result += " - localhost resolution: FAILED`r`n"
        }
    } catch {
        $result += " - localhost resolution: FAILED`r`nError: $_`r`n"
    }
    
    # Test local NIC DNS resolution
    $interfaces = Get-NetIPConfiguration
    foreach ($interface in $interfaces) {
        $dnsServers = $interface.DNSServer.ServerAddresses
        if ($dnsServers) {
            $result += " - Interface $($interface.InterfaceAlias) DNS:`r`n"
            foreach ($dns in $dnsServers) {
                try {
                    $dnsResult = Resolve-DnsName -Name "localhost" -Server $dns -ErrorAction Stop
                    if ($dnsResult) {
                        $result += "   - DNS Server ${dns}: PASSED`r`n"
                        $success = $true
                    } else {
                        $result += "   - DNS Server ${dns}: FAILED`r`n"
                    }
                } catch {
                    $result += "   - DNS Server ${dns}: FAILED (Error: $_)`r`n"
                }
            }
        }
    }
    
    # Test AD domain if joined
    try {
        $domain = (Get-WmiObject Win32_ComputerSystem).Domain
        if ($domain -and $domain -ne "WORKGROUP") {
            $result += " - Active Directory Domain Test ($domain):`r`n"
            $domainControllers = Resolve-DnsName -Name $domain -Type SRV -ErrorAction SilentlyContinue
            if ($domainControllers) {
                $result += "   - Domain DNS Resolution: PASSED`r`n"
                $success = $true
                foreach ($dc in $domainControllers) {
                    if (Test-Connection -ComputerName $dc.NameTarget -Count 2 -Quiet) {
                        $result += "   - DC $($dc.NameTarget): Ping PASSED`r`n"
                    } else {
                        $result += "   - DC $($dc.NameTarget): Ping FAILED`r`n"
                    }
                }
            } else {
                $result += "   - Domain DNS Resolution: FAILED`r`n"
            }
        } else {
            $result += " - Active Directory Test: SKIPPED (Not domain-joined)`r`n"
        }
    } catch {
        $result += " - Active Directory Test: FAILED (Error: $_)`r`n"
    }
    
    Write-OutputBox $result
    Update-Progress 80 "Local DNS Test Complete"
    return $success
}

function Test-PublicDNS {
    Update-Progress 85 "Testing Public DNS Resolution..."
    $result = "Public DNS Resolution Test:`r`n"
    $success = $false
    $testDomains = @("google.com", "cloudflare.com")
    
    foreach ($domain in $testDomains) {
        try {
            $dnsResult = [System.Net.Dns]::GetHostAddresses($domain)
            if ($dnsResult) {
                $result += " - ${domain} resolution: PASSED`r`n"
                $success = $true
            } else {
                $result += " - ${domain} resolution: FAILED`r`n"
            }
        } catch {
            $result += " - ${domain} resolution: FAILED`r`nError: $_`r`n"
        }
    }
    Write-OutputBox $result
    Update-Progress 90 "Public DNS Test Complete"
    return $success
}

function Test-ExternalPing {
    Update-Progress 95 "Testing External Ping..."
    $result = "External Ping Test:`r`n"
    $success = $false
    $testTargets = @("8.8.8.8", "1.1.1.1") # Google and Cloudflare public DNS servers
    
    foreach ($target in $testTargets) {
        if (Test-Connection -ComputerName $target -Count 2 -Quiet) {
            $result += " - Target ${target}: PASSED`r`n"
            $success = $true
        } else {
            $result += " - Target ${target}: FAILED`r`n"
        }
    }
    Write-OutputBox $result
    Update-Progress 100 "External Ping Test Complete"
    return $success
}

function Test-DNSServersPerInterface {
    Update-Progress 25 "Testing DNS Servers per Interface..."
    $result = "DNS Servers Test per Interface:`r`n"
    $success = $false
    $interfaces = Get-NetIPConfiguration
    
    foreach ($interface in $interfaces) {
        $result += "Interface: $($interface.InterfaceAlias)`r`n"
        $dnsServers = $interface.DNSServer.ServerAddresses
        if ($dnsServers) {
            foreach ($server in $dnsServers) {
                if (Test-Connection -ComputerName $server -Count 2 -Quiet) {
                    $result += " - DNS Server ${server}: PASSED`r`n"
                    $success = $true
                } else {
                    $result += " - DNS Server ${server}: FAILED`r`n"
                }
            }
        } else {
            $result += " - No DNS Servers configured`r`n"
        }
        $result += "`r`n"
    }
    Write-OutputBox $result
    Update-Progress 30 "DNS Servers Test Complete"
    return $success
}

# Create buttons for individual tests
$tests = @(
    @{Name="Physical Link"; Func={Test-PhysicalLink}},
    @{Name="Local Gateway Ping"; Func={Test-LocalGatewayPing}},
    @{Name="ISP Gateway Ping"; Func={Test-ISPGatewayPing}},
    @{Name="Local DNS"; Func={Test-LocalDNS}},
    @{Name="Public DNS"; Func={Test-PublicDNS}},
    @{Name="DNS Servers"; Func={Test-DNSServersPerInterface}},
    @{Name="External Ping"; Func={Test-ExternalPing}}
)

$yPos = 380
foreach ($test in $tests) {
    $button = New-Object System.Windows.Forms.Button
    $button.Location = New-Object System.Drawing.Point(10, $yPos)
    $button.Size = New-Object System.Drawing.Size(120, 30)
    $button.Text = $test.Name
    $button.Add_Click($test.Func)
    $form.Controls.Add($button)
    $yPos += 40
}

# Create Run All Tests button
$runAllButton = New-Object System.Windows.Forms.Button
$runAllButton.Location = New-Object System.Drawing.Point(150, 380)
$runAllButton.Size = New-Object System.Drawing.Size(120, 30)
$runAllButton.Text = "Run All Tests"
$runAllButton.Add_Click({
    Write-OutputBox "=== Running All Tests ===`r`n"
    Update-Progress 0 "Starting Tests..."
    $results = @()
    foreach ($test in $tests) {
        $result = & $test.Func
        $results += @{Name=$test.Name; Passed=$result}
    }
    $summary = "`r`n=== Test Summary ===`r`n"
    foreach ($result in $results) {
        $status = if ($result.Passed) { "PASSED" } else { "FAILED" }
        $summary += "$($result.Name): $status`r`n"
    }
    Write-OutputBox $summary
    Update-Progress 100 "All Tests Complete"
    $statusLabel.Text = "Status: Idle"
    [System.Windows.Forms.MessageBox]::Show($summary, "Test Results")
})
$form.Controls.Add($runAllButton)

# Create Clear Output button
$clearButton = New-Object System.Windows.Forms.Button
$clearButton.Location = New-Object System.Drawing.Point(150, 420)
$clearButton.Size = New-Object System.Drawing.Size(120, 30)
$clearButton.Text = "Clear Output"
$clearButton.Add_Click({ 
    $outputBox.Clear()
    Update-Progress 0 "Idle"
    $statusLabel.Text = "Status: Idle"
})
$form.Controls.Add($clearButton)

# Show the form
[void]$form.ShowDialog()
