function prompt {
    $oldColor = [Console]::ForegroundColor
    [Console]::ForegroundColor = 'Cyan'
    Write-Host ("[") -NoNewline

    [Console]::ForegroundColor = 'Magenta'
    Write-Host ($env:USERNAME) -NoNewline 

    [Console]::ForegroundColor = 'White'
    Write-Host ("@") -NoNewline

    [Console]::ForegroundColor = 'Red'
    Write-Host ([System.Net.Dns]::GetHostName()) -NoNewline

    [Console]::ForegroundColor = 'Cyan'
    Write-Host ("] ") -NoNewline

    [Console]::ForegroundColor = 'Green'
    Write-Host (Get-Location) -NoNewline
    [Console]::ForegroundColor = $oldColor
    return "> "
}
