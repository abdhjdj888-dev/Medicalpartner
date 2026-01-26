# Test script for chat API
$body = '{"messages":[{"role":"user","content":"Hello"}]}'

try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000/api/chat" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
    Write-Host "Response Status:" $response.StatusCode
    Write-Host "Response Content:" $response.Content
} catch {
    Write-Host "Error:" $_.Exception.Message
}