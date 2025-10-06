$json = @"
[
    {
        "preview": false,
        "result": {
            "_time": "2024-06-20T10:00:00.000+00:00",
            "callsite": "NYC",
            "removeme": "remove me",
            "message": "Gateway bottomline request: {\"Payload\":\"dHdlbnR5LWVpZ2h0\",\"removefield2\":\"remove field 2\",\"field3\":\"field 3\"} "
        }
    }
]
"@

$cleaned= $json.Replace('"Gateway bottomline request: ','').Replace('} "','}').Replace('\"','"')
Write-Host $cleaned

$jObj= $cleaned | ConvertFrom-Json
$jObj[0].result.message.payload= [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($jObj[0].result.message.payload))
$jObj | ConvertTo-Json | Write-Host