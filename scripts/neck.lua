local mp=require 'mp'
local utils=require 'mp.utils'
mp.register_script_message('neck-open',function()
 local r=utils.subprocess({args={'powershell.exe','-NoProfile','-STA','-Command','Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Filter="Videos|*.mp4;*.mkv;*.avi;*.mov;*.webm;*.wmv;*.flv;*.m4v;*.ts;*.mpeg;*.mpg|All files|*.*"; if($d.ShowDialog() -eq "OK"){[Console]::Write($d.FileName)}'},cancellable=false})
 if r.status==0 and r.stdout~='' then mp.commandv('loadfile',r.stdout,'replace') end
end)
