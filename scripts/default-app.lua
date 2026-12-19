local mp=require 'mp'
local utils=require 'mp.utils'
local marker=mp.command_native({'expand-path','~~/default-app-seen'})
local function open_settings()
 mp.command_native_async({name='subprocess',args={'explorer.exe','ms-settings:defaultapps'},playback_only=false},function() end)
end
mp.add_key_binding('Ctrl+d','neck-default-app',open_settings)
local f=io.open(marker,'r')
if f then f:close() else
 mp.add_timeout(0.5,function()
  mp.command_native_async({name='subprocess',args={'powershell.exe','-NoProfile','-STA','-Command','Add-Type -AssemblyName System.Windows.Forms; if ([System.Windows.Forms.MessageBox]::Show("Establecer NeckPlay como reproductor predeterminado?","NeckPlay","YesNo","Question") -eq "Yes") { Start-Process "ms-settings:defaultapps" }'},playback_only=false},function(ok,res)
   if ok and res and res.status==0 then local m=io.open(marker,'w');if m then m:write('1');m:close() end end
  end)
 end)
end
