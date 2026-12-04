function get-publicip{
(Invoke-WebRequest -Uri "https://api.ipify.org/" -UseBasicParsing).Content
}

#DNSFilter monitor (starting in V3-V4) has more advanced function that checks with multiple providers
