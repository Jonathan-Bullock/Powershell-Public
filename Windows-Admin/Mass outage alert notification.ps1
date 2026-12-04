Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# 1. Create the Form - INCREASED HEIGHT from 220 to 320
$form = New-Object System.Windows.Forms.Form
$form.Text = "IT Alert: Microsoft Service Interruption"
$form.Size = New-Object System.Drawing.Size(400, 320) 
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MinimizeBox = $false
$form.MaximizeBox = $false
$form.TopMost = $true 

# 2. Add the Warning Icon
$iconBox = New-Object System.Windows.Forms.PictureBox
$iconBox.Location = New-Object System.Drawing.Point(20, 20)
$iconBox.Size = New-Object System.Drawing.Size(32, 32)
$iconBox.Image = [System.Drawing.SystemIcons]::Warning.ToBitmap()
$iconBox.SizeMode = [System.Windows.Forms.PictureBoxSizeMode]::StretchImage

# 3. Add the Main Message Text - INCREASED HEIGHT from 70 to 150
$label = New-Object System.Windows.Forms.Label
$label.Location = New-Object System.Drawing.Point(65, 20)
$label.Size = New-Object System.Drawing.Size(300, 150) 
$label.Text = "Starting Afternoon of January 22`n`nMicrosoft is currently experiencing an outage which impacts Multiple Services.`n`nIT Support is aware of the issue. `n`nIf you have an urgent issue that requires immediate attention please use the support tray icon or Web form to submit a ticket or call our office at <SUPPORT_PHONE>."

# 4. Add the Clickable Link - MOVED DOWN Y Axis from 95 to 180
$linkLabel = New-Object System.Windows.Forms.LinkLabel
$linkLabel.Location = New-Object System.Drawing.Point(65, 180)
$linkLabel.AutoSize = $true
$linkLabel.Text = "Click here for Microsoft Status Page"
$linkLabel.Links.Add(0, $linkLabel.Text.Length, "https://status.cloud.microsoft/")

$linkLabel.Add_LinkClicked({
    [System.Diagnostics.Process]::Start("https://status.cloud.microsoft/")
})

# 5. Add the OK Button - MOVED DOWN Y Axis from 130 to 220
$okButton = New-Object System.Windows.Forms.Button
$okButton.Location = New-Object System.Drawing.Point(140, 220)
$okButton.Size = New-Object System.Drawing.Size(100, 30)
$okButton.Text = "OK"
$okButton.DialogResult = [System.Windows.Forms.DialogResult]::OK

# Add controls to form
$form.Controls.Add($iconBox)
$form.Controls.Add($label)
$form.Controls.Add($linkLabel)
$form.Controls.Add($okButton)
$form.AcceptButton = $okButton

# Show the form
$form.ShowDialog() | Out-Null
$form.Dispose()