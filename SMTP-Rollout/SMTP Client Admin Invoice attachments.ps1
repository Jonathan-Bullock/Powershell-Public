#Used to send bulk emails to Admin@ with seperate messages for each invoice attached

#set working directory
set-location "$env:USERPROFILE\Downloads\Invoices"
$Filepath = Get-Location
$Invoices = Get-ChildItem
# Get the credential
$credential = Get-Credential


foreach ($Invoice in $Invoices) {
    ## Define the Send-MailMessage parameters
    $mailParams = @{
        SmtpServer                 = 'mail.smtp2go.com'
        Port                       = '2525' # or '25' if not using TLS
        UseSSL                     = $true ## or not if using non-TLS
        Credential                 = $credential
        From                       = 'invoices@example.com'#make sure the from address is updated before sending
        To                         = 'admin@example.com'
        Subject                    = "Invoice: $($Invoice.name)"
        Body                       = "See attached Invoice $($Invoice.name)"
        Attachments                = (Join-Path $Filepath $Invoice.name)
        DeliveryNotificationOption = 'OnFailure', 'OnSuccess'
    }

    ## Send the message
    Send-MailMessage @mailParams
}