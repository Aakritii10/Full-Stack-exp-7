$ErrorActionPreference = 'Stop'

function Invoke-Request {
    param(
        [Parameter(Mandatory=$true)][string]$Method,
        [Parameter(Mandatory=$true)][string]$Url,
        [Parameter(Mandatory=$false)][string]$Username,
        [Parameter(Mandatory=$false)][string]$Password,
        [Parameter(Mandatory=$true)][string]$Label
    )

    $headers = @{}
    if ($Username) {
        $pair = "$Username`:$Password"
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($pair)
        $b64 = [Convert]::ToBase64String($bytes)
        $headers['Authorization'] = "Basic $b64"
    }

    try {
        $resp = Invoke-WebRequest -Method $Method -Uri $Url -Headers $headers -UseBasicParsing
        $status = [int]$resp.StatusCode
        $body = $resp.Content
    } catch {
        $we = $_.Exception
        if ($we.Response) {
            $status = [int]$we.Response.StatusCode
            $sr = New-Object System.IO.StreamReader($we.Response.GetResponseStream())
            $body = $sr.ReadToEnd()
        } else {
            $status = -1
            $body = $we.Message
        }
    }

    "[$Label] $Method $Url -> $status"
    if ($body) {
        $body
    }
    ""
}

$baseUrl = $env:BASE_URL
if (-not $baseUrl) { $baseUrl = 'http://localhost:8080' }

Invoke-Request -Method GET  -Url "$baseUrl/api/public/hello"     -Label 'PUBLIC (no auth)'
Invoke-Request -Method POST -Url "$baseUrl/api/auth/login"       -Label 'LOGIN (no auth => 401)'
Invoke-Request -Method POST -Url "$baseUrl/api/auth/login"       -Username 'user1'  -Password 'user123'  -Label 'LOGIN (USER => 200)'
Invoke-Request -Method GET  -Url "$baseUrl/api/user/profile"     -Label 'USER endpoint (no auth => 401)'
Invoke-Request -Method GET  -Url "$baseUrl/api/user/profile"     -Username 'user1'  -Password 'user123'  -Label 'USER endpoint (USER => 200)'
Invoke-Request -Method GET  -Url "$baseUrl/api/admin/dashboard"  -Username 'user1'  -Password 'user123'  -Label 'ADMIN endpoint (USER => 403)'
Invoke-Request -Method GET  -Url "$baseUrl/api/admin/dashboard"  -Username 'admin1' -Password 'admin123' -Label 'ADMIN endpoint (ADMIN => 200)'
