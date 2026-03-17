$ErrorActionPreference = "Stop"
$baseDir = $PSScriptRoot
if ([string]::IsNullOrEmpty($baseDir)) {
    $baseDir = (Get-Location).Path
}

Write-Host "Starting server in: $baseDir" -ForegroundColor Cyan

# 1. API Key Setup
$apiKeyFile = Join-Path $baseDir "api_key.txt"
$geminiApiKey = $env:GEMINI_API_KEY

if (-not $geminiApiKey) {
    if (Test-Path $apiKeyFile) {
        $geminiApiKey = (Get-Content $apiKeyFile).Trim()
        Write-Host "Loaded Gemini API Key from api_key.txt" -ForegroundColor Green
    } else {
        Write-Host "No Gemini API Key found." -ForegroundColor Yellow
        $geminiApiKey = Read-Host "Please enter your Gemini API Key (get one from https://aistudio.google.com/app/apikey)"
        if ($geminiApiKey) {
            $geminiApiKey = $geminiApiKey.Trim()
            Set-Content $apiKeyFile $geminiApiKey
            Write-Host "Saved API Key to api_key.txt" -ForegroundColor Green
        } else {
            Write-Host "ERROR: Server requires a Gemini API Key to function." -ForegroundColor Red
            Read-Host "Press Enter to exit..."
            exit
        }
    }
}

# 2. Server Setup
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8090/")

try {
    $listener.Start()
    Write-Host ""
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host "  QA SUPERPOWER APP SERVER STARTED" -ForegroundColor Green
    Write-Host "  URL: http://localhost:8090" -ForegroundColor White
    Write-Host "  Press Ctrl+C to stop the server" -ForegroundColor Gray
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host ""
} catch {
    Write-Host "ERROR: Could not start listener. Port 8090 might be in use." -ForegroundColor Red
    Write-Host "Try closing other instances or running: Stop-Process -Id (Get-NetTCPConnection -LocalPort 8090).OwningProcess -Force" -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    exit
}

# 3. Main Loop
while ($listener.IsListening) {
    try {
        $ctx = $listener.GetContext()
        $resp = $ctx.Response
        
        # Consistent CORS for all responses
        $resp.AddHeader("Access-Control-Allow-Origin", "*")
        $resp.AddHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
        $resp.AddHeader("Access-Control-Allow-Headers", "Content-Type")

        if ($ctx.Request.HttpMethod -eq "OPTIONS") {
            $resp.StatusCode = 200
            $resp.OutputStream.Close()
            continue
        }

        $localPath = $ctx.Request.Url.LocalPath
        if ($localPath -eq "/") { $localPath = "/index.html" }

        # API Handler
        if ($ctx.Request.HttpMethod -eq "POST" -and $localPath -eq "/api/audit") {
            try {
                $reader = New-Object System.IO.StreamReader($ctx.Request.InputStream)
                $body = $reader.ReadToEnd()
                $jsonBody = ConvertFrom-Json $body
                $targetUrl = $jsonBody.url

                Write-Host "[API] Request for: $targetUrl" -ForegroundColor Cyan

                # Path to the Skill (relative to project root)
                $projectRoot = Split-Path -Parent $baseDir
                $skillPath = Join-Path $projectRoot ".agents\skills\qa-agent-skill\SKILL.md"
                
                $systemInstruction = ""
                if (Test-Path $skillPath) {
                    $systemInstruction = [System.IO.File]::ReadAllText($skillPath)
                } else {
                    Write-Host "WARNING: SKILL.md not found at $skillPath" -ForegroundColor Yellow
                }

                $prompt = "You are an expert QA Agent. Please audit the following URL: $targetUrl`nReturn exact JSON structure."
                
                $apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$geminiApiKey"
                $payload = @{
                    system_instruction = @{ parts = @(@{ text = $systemInstruction }) }
                    contents = @(@{ parts = @(@{ text = $prompt }) })
                    generationConfig = @{ response_mime_type = "application/json" }
                }
                $payloadJson = $payload | ConvertTo-Json -Depth 10

                Write-Host "[API] Calling Gemini..." -ForegroundColor Gray
                $response = Invoke-RestMethod -Uri $apiUrl -Method Post -ContentType "application/json" -Body $payloadJson
                $textResp = $response.candidates[0].content.parts[0].text
                
                $bytes = [System.Text.Encoding]::UTF8.GetBytes($textResp)
                $resp.StatusCode = 200
                $resp.ContentType = "application/json"
                $resp.OutputStream.Write($bytes, 0, $bytes.Length)
                Write-Host "[API] Success." -ForegroundColor Green
            } catch {
                $err = $_.Exception.Message
                if ($_.Exception.Response) {
                    try {
                        $stream = $_.Exception.Response.GetResponseStream()
                        $errReader = New-Object System.IO.StreamReader($stream)
                        $err = $errReader.ReadToEnd()
                    } catch {}
                }
                Write-Host "ERROR in API: $err" -ForegroundColor Red
                $errorJson = @{ error = $err } | ConvertTo-Json -Compress
                $bytes = [System.Text.Encoding]::UTF8.GetBytes($errorJson)
                $resp.StatusCode = 500
                $resp.ContentType = "application/json"
                $resp.OutputStream.Write($bytes, 0, $bytes.Length)
            }
            $resp.OutputStream.Close()
            continue
        }

        # Static File Handler
        $filePath = Join-Path $baseDir $localPath.TrimStart("/")
        if (Test-Path $filePath -PathType Leaf) {
            $content = [System.IO.File]::ReadAllBytes($filePath)
            $ext = [System.IO.Path]::GetExtension($filePath)
            $resp.ContentType = switch ($ext) {
                ".html" { "text/html; charset=utf-8" }
                ".css"  { "text/css; charset=utf-8" }
                ".js"   { "application/javascript; charset=utf-8" }
                default { "application/octet-stream" }
            }
            $resp.OutputStream.Write($content, 0, $content.Length)
        } else {
            $resp.StatusCode = 404
            Write-Host "404 - Not Found: $localPath" -ForegroundColor Yellow
        }
        $resp.OutputStream.Close()
    } catch {
        Write-Host "Loop Error: $_" -ForegroundColor Red
    }
}

