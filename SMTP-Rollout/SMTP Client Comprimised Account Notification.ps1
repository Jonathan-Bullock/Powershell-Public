#Used to send bulk email alert to recimiants who have recieved Spam messages from a comprimised valid account



function Open-FileDiolog {
    if ($FileBrowser -eq $null)
        {
            #File Explorer Diolog Object
            $FileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{
                InitialDirectory = "$env:USERPROFILE\Documents\Inventory"
                Filter           = 'List (*.csv)|*.csv|All  (*.*)|*.*'
            }
        }
    $null = $FileBrowser.ShowDialog()
    if (!($FileBrowser.SafeFileName).ToUpper().contains('.CSV')){
        Write-Warning 'You have selected a file that is not a CSV. This may have unintended results!'
        }
    return $FileBrowser.FileName
}

# Get the credential
$credential = Get-Credential

$emailList = Import-Csv (Open-FileDiolog)

foreach ($email in $emailList) {
    ## Define the Send-MailMessage parameters
    $mailParams = @{
        SmtpServer                 = 'mail.smtp2go.com'
        Port                       = '2525' # or '25' if not using TLS
        UseSSL                     = $true ## or not if using non-TLS
        Credential                 = $credential
        From                       = 'no-reply@example.com'#make sure the from address is updated before sending
        To                         = $email.Recipiant
        Subject                    = "Compromised Email <user@example.com>"
        Body                       = "You are receiving this notice since you were sent an email from <user@example.com> with the Subject: $($email.Subject)
TimeStamp: $($email.TimeStamp).
Do not open the email or the attached files or click links in this message. 
        
If you have opened this email or associated links or attachments we advise that you contact your IT Provider.
        
If you have further questions about this please email support@example.com and reference case: <CASE_ID>"
        DeliveryNotificationOption = 'OnFailure', 'OnSuccess'
    }

    ## Send the message
    Send-MailMessage @mailParams
}

<# ------------Begin Comments------------
Credits: https://adamtheautomator.com/office-365-direct-send/

Instructions for setting up with Microsoft: 
https://docs.microsoft.com/en-us/exchange/clients-and-mobile-in-exchange-online/authenticated-client-smtp-submission
https://aka.ms/smtp_auth_disabled

   ------------End   Comments------------#>
