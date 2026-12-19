local mp=require 'mp'
local function check()
 local path=mp.command_native({'expand-path','~~/version.txt'})
 local f=io.open(path,'r'); if not f then return end
 local version=f:read('*l'); f:close()
 if not version or not version:match('^%d+%.%d+%.%d+$') then return end
 local ps=[[
 $ErrorActionPreference='Stop'
 Add-Type -AssemblyName System.Windows.Forms
 $r=Invoke-RestMethod 'https://api.github.com/repos/Dannfdezz/neckplay/releases/latest'
 if ([version]($r.tag_name.TrimStart('v')) -le [version]']]..version..[[') { exit 0 }
 $a=$r.assets | Where-Object name -eq 'NeckPlay-Setup.exe' | Select-Object -First 1
 if (!$a -or $a.browser_download_url -notmatch '^https://github.com/Dannfdezz/neckplay/releases/download/') { exit 1 }
 if ([System.Windows.Forms.MessageBox]::Show("Nueva version disponible. Instalar ahora?","NeckPlay","YesNo","Question") -ne "Yes") { exit 0 }
 $p=Join-Path ([System.IO.Path]::GetTempPath()) ('NeckPlay-'+[guid]::NewGuid()+'.exe')
 Invoke-WebRequest $a.browser_download_url -OutFile $p
 if (!$a.digest -or $a.digest -ne ('sha256:'+(Get-FileHash $p -Algorithm SHA256).Hash.ToLower())) { Remove-Item $p; throw 'Checksum mismatch or missing digest' }
 Start-Process $p -ArgumentList '/CLOSEAPPLICATIONS','/RESTARTAPPLICATIONS'
 ]]
 mp.command_native_async({name='subprocess',args={'powershell.exe','-NoProfile','-STA','-Command',ps},playback_only=false},function(ok,res) if not ok or not res or res.status~=0 then mp.osd_message('No se pudo comprobar la actualizacion',3) end end)
end
mp.add_timeout(8,check)
mp.add_key_binding('Ctrl+Shift+u','neck-check-update',check)
