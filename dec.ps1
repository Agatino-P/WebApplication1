# $json= Get-Content ./base64.json | ConvertFrom-Json 
# foreach ($item in $json) {
#     $item.text = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($item.text))
# }
# $json | ConvertTo-Json -Depth 10 | Set-Content -Path "./data.json"
# Write-Host "Decoded base64 content and saved to data.json"

$json= Get-Content ./splunk.json | ConvertFrom-Json 
foreach ($item in $json) {
    $result = $item.result
    $result.PSObject.Properties.Remove('removeme')
    
    $pattern = "Gateway bottomline request: (.*)"
    if ($result.message -match $pattern) {
        $messageValueString = $matches[1]
        $messageValueObj = $messageValueString | ConvertFrom-Json
        $messageValueObj.PSObject.Properties.Remove('removefield2')
        
        $messageValueObj.Payload = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($messageValueObj.Payload))
        Write-Host "Decoded Payload: $messageValueObj"
        
        $result.message = $messageValueObj
        

        $result | ConvertTo-Json | Out-File -FilePath "./decoded_output.txt" -Append 
    }
    else {
        Write-Host "no match in: $($result.message)"
    }
}

