local mp=require 'mp'
local ass=mp.create_osd_overlay('ass-events')
local visible=false
local top=false
local top_last=-100
local bottom_last=-100
local dragging=false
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
 if not visible and not top then ass:remove(); return end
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
 if top then
  for i=0,9 do rect(0,i*5,w,i*5+5,'101010',string.format('%02X',65+i*18)) end
  label(20,12,'NeckPlay',17)
  label(w-130,10,'−',23)
  label(w-85,10,'□',23)
  label(w-40,10,'×',23)
 end
 if visible then
 for i=0,15 do
  rect(0,h-80+i*5,w,h-75+i*5,'101010',string.format('%02X',245-i*12))
 end
 rect(20,h-49,w-20,h-46,'777777','50')
 if d>0 then rect(20,h-49,20+(w-40)*math.min(1,p/d),h-46,'FFFFFF') end
 label(20,h-36,mp.get_property_bool('pause') and '▶' or 'Ⅱ',21)
 label(58,h-32,time(p)..' / '..time(d),15)
 label(w-145,h-35,mp.get_property_bool('mute') and '♩' or '♪',23)
 label(w-100,h-35,'⊕',23)
 label(w-52,h-35,'⛶',23)
 if y>=h-58 and y<=h-40 and d>0 then label(math.max(20,math.min(w-80,x-20)),h-100,time(d*math.max(0,math.min(1,(x-20)/(w-40)))),18) end
 if preview.active then
  local px=math.max(12,math.min(w-212,x-100)); local py=math.max(12,h-190)
  rect(px,py,px+200,py+112,'20232B')
  label(px+10,py+10,'PREVIEW  '..time(preview.last),15)
  label(px+10,py+38,'Captura de fotograma',13)
 end
 end
 ass.res_x=w;ass.res_y=h;ass.data=table.concat(out,'\n');ass:update()
end
mp.add_periodic_timer(0.1,function()
 local now=mp.get_time()
 local w,h=mp.get_osd_size()
 local x,y=mp.get_mouse_pos()
 local inside=x>=0 and x<w and y>=0 and y<h
 if inside and y<50 then top_last=now end
 if inside and y>=h-80 then bottom_last=now end
 top=now-top_last<1
 visible=dragging or now-bottom_last<1
 draw()
end)
local last_seek=0
local function scrub(final)
 local w,h=mp.get_osd_size()
 if w<=40 then return end
 local x,y=mp.get_mouse_pos()
 local now=mp.get_time()
 if not final and now-last_seek<0.08 then return end
 last_seek=now
 mp.commandv('seek',100*math.max(0,math.min(1,(x-20)/(w-40))),'absolute-percent',final and 'exact' or 'keyframes')
end
mp.add_forced_key_binding('mouse_move','neck-move',function()
 last=mp.get_time()
 local w,h=mp.get_osd_size();local x,y=mp.get_mouse_pos()
 if y>=0 and y<50 then top_last=last;top=true end
 if y>=h-80 and y<h then bottom_last=last;visible=true end
 if dragging then scrub(false) end
 draw()
end)
mp.add_forced_key_binding('MBTN_LEFT','neck-click',function(e)
 if e.event=='up' then
  if dragging then dragging=false;scrub(true);last=mp.get_time();draw() end
  return
 end
 if e.event~='down' and e.event~='press' then return end
 local w,h=mp.get_osd_size();local x,y=mp.get_mouse_pos()
 if top and y>=0 and y<50 and x>w-145 then
  if x>w-50 then mp.commandv('quit')
  elseif x>w-95 then
   if mp.get_property_bool('fullscreen') then mp.set_property_bool('fullscreen',false) else mp.commandv('cycle','window-maximized') end
  else mp.set_property_bool('fullscreen',false);mp.set_property_bool('window-minimized',true) end
 elseif visible and y>=h-58 and y<=h-40 then
  dragging=e.event=='down';scrub(not dragging)
 elseif visible and y>h-40 and x>w-70 then mp.commandv('cycle','fullscreen')
 elseif visible and y>h-40 and x>w-118 then mp.commandv('script-message','neck-open')
 elseif visible and y>h-40 and x>w-165 then mp.commandv('cycle','mute')
 else mp.commandv('cycle','pause') end
 last=mp.get_time();draw()
end,{complex=true})
mp.set_property('osc','no')
mp.add_key_binding('Ctrl+u','neck-update',function()
 mp.command_native_async({name='subprocess',args={'explorer.exe','https://github.com/Dannfdezz/neckplay/releases/latest'},playback_only=false},function() end)
end)
