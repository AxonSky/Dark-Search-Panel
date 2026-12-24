$dir = "C:\Windows\SystemApps\Microsoft.Windows.Search_cw5n1h2txyewy\cache\Local\Desktop"
takeown /f $dir /r /d y | Out-Null
icacls $dir /grant Administrators:F /t | Out-Null

New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\Desktop\SearchCSS_Backup" | Out-Null
Copy-Item "$dir\*.css" "$env:USERPROFILE\Desktop\SearchCSS_Backup" -Force

Get-ChildItem "$dir\*.css" | ForEach-Object {
    $c = Get-Content $_.FullName -Raw
    $c = $c -replace 'background-color:\s*(#fff\b|#ffffff\b|white\b|rgb\(255,\s*255,\s*255\))', 'background-color:#1f1f1f'
    $c = $c -replace 'background:\s*(#fff\b|#ffffff\b|white\b|rgb\(255,\s*255,\s*255\))', 'background:#1f1f1f'
    $c = $c -replace '(?<!-)color:\s*(#000\b|#000000\b|black\b|rgb\(0,\s*0,\s*0\)|#111\b|#111111\b)', 'color:#f3f3f3'
    $c = $c -replace '(background(?:-color)?:\s*)(#f[0-9a-f]{5}|#e[0-9a-f]{5}|#f[0-9a-f]{2}|#e[0-9a-f]{2}|rgba?\(24\d,\s*24\d,\s*24\d[^)]*\)|rgba?\(25\d,\s*25\d,\s*25\d[^)]*\))', '$1#262626'
    $c = $c -replace '((?<!-)color:\s*)(#[0-6][0-9a-f]{5}|#[0-6][0-9a-f]{2}|rgba?\([0-9]{1,2},\s*[0-9]{1,2},\s*[0-9]{1,2}[^)]*\))', '$1#e5e5e5'

    Set-Content $_.FullName $c -NoNewline -Encoding UTF8
}

taskkill /f /im SearchApp.exe
