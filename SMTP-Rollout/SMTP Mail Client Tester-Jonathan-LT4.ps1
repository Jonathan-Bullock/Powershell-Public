#Used to Test SMTP authentication against a server

# Get the credential
$credential = Get-Credential

## Define the Send-MailMessage parameters
$mailParams = @{
    SmtpServer                 = 'smtp.office365.com'
    Port                       = '587' # or '25' if not using TLS
    UseSSL                     = $true ## or not if using non-TLS
    Credential                 = $credential
    From                       = '<From Address>'#make sure the from address is updated before sending
    To                         = '<Recipiant address>'
    Subject                    = "SMTP Client Submission - $(Get-Date -Format g)"
    Body                       = 'This is a test email using SMTP Client Submission via powershell'
    DeliveryNotificationOption = 'OnFailure', 'OnSuccess'
    #Attachments                = 'C:\Users\<attached Files>'
}

## Send the message
Send-MailMessage @mailParams

<# ------------Begin Comments------------
Credits: https://adamtheautomator.com/office-365-direct-send/

Instructions for setting up with Microsoft: 
https://docs.microsoft.com/en-us/exchange/clients-and-mobile-in-exchange-online/authenticated-client-smtp-submission
https://aka.ms/smtp_auth_disabled

   ------------End   Comments------------#>
