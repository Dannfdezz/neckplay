local mp=require 'mp'
local ass=mp.create_osd_overlay('ass-events')
local visible=true
local last=mp.get_time()
local buttons={}
local preview={active=false,last=-1,original=0}
local preview_file=mp.command_native({'expand-path','~~/thumb-preview.jpg'})
local function time(t)
 t=math.max(0,math.floor(t or 0))
 return string.format('%d:%02d',math.floor(t/60),t%60)
end
local function draw()
 local w,h=mp.get_osd_size()
 if w<300 or h<150 then return end
 if not visible then ass:remove(); return end
 local p=mp.get_property_number('time-pos',0)
 local d=mp.get_property_number('duration',0)
 local x,y=mp.get_mouse_pos()
 local out={}
 local function rect(a,b,c,e,color,alpha)
  out[#out+1]=string.format('{\\an7\\pos(0,0)\\bord0\\shad0\\1c&H%s&\\1a&H%s&\\p1}m %d %d l %d %d %d %d %d %d{\\p0}',color,alpha or '00',a,b,c,b,c,e,a,e)
 end
 local function label(a,b,s,size)
  out[#out+1]=string.format('{\\an7\\pos(%d,%d)\\fs%d\\fnSegoe UI\\bord1\\shad0}%s',a,b,size,s)
 end
 rect(0,h-76,w,h,'171717','38')
 rect(20,h-66,w-20,h-62,'555555')
 if d>0 then rect(20,h-66,20+(w-40)*math.min(1,p/d),h-62,'FFFFFF') end
 label(20,h-48,mp.get_property_bool('pause') and '▶' or 'Ⅱ',24)
 label(64,h-45,time(p)..' / '..time(d),17)
 label(w-245,h-45,'VOL '..math.floor(mp.get_property_number('volume',0)),16)
 label(w-150,h-45,'OPEN',16)
 label(w-78,h-45,'FULL',16)
 if y>=h-76 and y<=h-54 and d>0 then label(math.max(20,math.min(w-80,x-20)),h-100,time(d*math.max(0,math.min(1,(x-20)/(w-40)))),18) end
 if preview.active then
  local px=math.max(12,math.min(w-212,x-100)); local py=math.max(12,h-190)
  rect(px,py,px+200,py+112,'20232B')
  label(px+10,py+10,'PREVIEW  '..time(preview.last),15)
  label(px+10,py+38,'Captura de fotograma',13)
 end
 ass.res_x=w;ass.res_y=h;ass.data=table.concat(out,'\n');ass:update()
end
mp.add_periodic_timer(0.1,function()
 if mp.get_time()-last>2 and not mp.get_property_bool('pause') then visible=false end
 draw()
end)
mp.add_forced_key_binding('mouse_move','neck-move',function() last=mp.get_time();visible=true;draw() end)
mp.add_periodic_timer(0.18,function()
 local w,h=mp.get_osd_size(); local x,y=mp.get_mouse_pos(); local d=mp.get_property_number('duration',0)
 if d<=0 or y<h-76 or y>h-54 or x<20 or x>w-20 then
  preview.active=false; draw(); return
 end
 local target=d*math.max(0,math.min(1,(x-20)/(w-40)))
 if math.abs(target-preview.last)<0.6 then return end
 preview.active=true; preview.last=target; preview.original=mp.get_property_number('time-pos',0)
 -- Keep a real frame capture for the preview and restore playback immediately.
 mp.commandv('seek',target,'absolute','exact')
 mp.commandv('screenshot-to-file',preview_file,'video')
 mp.commandv('seek',preview.original,'absolute','exact')
 draw()
end)
mp.add_forced_key_binding('MBTN_LEFT','neck-click',function()
 local w,h=mp.get_osd_size();local x,y=mp.get_mouse_pos()
 if visible and y>=h-76 and y<=h-54 then mp.commandv('seek',100*math.max(0,math.min(1,(x-20)/(w-40))),'absolute-percent','exact')
 elseif visible and y>h-54 and x>w-90 then mp.commandv('cycle','fullscreen')
 elseif visible and y>h-54 and x>w-160 then mp.commandv('script-message','neck-open')
 elseif visible and y>h-54 and x>w-260 then mp.commandv('cycle','mute')
 else mp.commandv('cycle','pause') end
 last=mp.get_time();visible=true;draw()
end)
mp.set_property('osc','no')
mp.add_key_binding('Ctrl+u','neck-update',function()
 mp.command_native_async({name='subprocess',args={'explorer.exe','https://github.com/Dannfdezz/neckplay/releases/latest'},playback_only=false},function() end)
end)
