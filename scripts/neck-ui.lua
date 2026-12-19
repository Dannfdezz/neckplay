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
local function layout(w,h)
 local bw=math.min(900,w-24)
 local l=math.floor((w-bw)/2)
 return l,l+bw,h-24,l+math.floor(bw*.36),l+bw-math.floor(bw*.25)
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
  if y>=0 and y<50 then
   if x>w-50 then rect(w-50,0,w,50,'2311E8')
   elseif x>w-95 then rect(w-95,0,w-50,50,'555555','50')
   elseif x>w-145 then rect(w-145,0,w-95,50,'555555','50') end
  end
  label(20,12,'NeckPlay',17)
  label(w-130,10,'−',23)
  label(w-85,10,'□',23)
  label(w-40,10,'×',23)
 end
 if visible then
 local l,r,base,s,e=layout(w,h)
 local cy=base-25
 local function round(a,b,c,d,rad,color,alpha)
  out[#out+1]=string.format('{\\an7\\pos(0,0)\\bord0\\shad0\\1c&H%s&\\1a&H%s&\\p1}m %d %d l %d %d b %d %d %d %d %d %d l %d %d b %d %d %d %d %d %d l %d %d b %d %d %d %d %d %d l %d %d b %d %d %d %d %d %d{\\p0}',color,alpha,a+rad,b,c-rad,b,c,b,c,b,c,b+rad,c,d-rad,c,d,c,d,c-rad,d,a+rad,d,a,d,a,d,a,d-rad,a,b+rad,a,b,a,b,a+rad,b)
 end
 round(l,base-50,r,base,12,'191919','28')
 local bw=r-l
 label(l+12,cy-13,mp.get_property_bool('pause') and '▶' or 'Ⅱ',22)
 if bw>=550 then
  label(l+50,cy-10,'↶10',16)
  label(l+100,cy-10,'30↷',16)
  label(l+150,cy-12,mp.get_property_bool('mute') and '♩' or '♪',20)
 end
 label(s-55,cy-9,time(p),14)
 rect(s,cy-2,e,cy+2,'888888','30')
 local pos=s+(e-s)*math.min(1,d>0 and p/d or 0)
 rect(s,cy-2,pos,cy+2,'E7D2D9')
 round(pos-5,cy-5,pos+5,cy+5,5,'FFFFFF','00')
 label(e+10,cy-9,time(d),14)
 label(r-55,cy-13,'⛶',22)
 if x>=s and x<=e and math.abs(y-cy)<=14 and d>0 then label(math.max(l,math.min(r-65,x-20)),base-78,time(d*(x-s)/(e-s)),16) end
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
 if w<300 then return end
 local l,r,base,s,e=layout(w,h)
 local x,y=mp.get_mouse_pos()
 local now=mp.get_time()
 if not final and now-last_seek<0.08 then return end
 last_seek=now
 mp.commandv('seek',100*math.max(0,math.min(1,(x-s)/(e-s))),'absolute-percent',final and 'exact' or 'keyframes')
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
 elseif visible then
  local l,r,base,s,finish=layout(w,h)
  if y>=base-50 and y<=base and x>=l and x<=r then
   if x>=s-8 and x<=finish+8 then dragging=e.event=='down';scrub(not dragging)
   elseif x>=r-65 then mp.commandv('cycle','fullscreen')
   elseif x<l+45 then mp.commandv('cycle','pause')
   elseif r-l>=550 and x<l+95 then mp.commandv('seek',-10)
   elseif r-l>=550 and x<l+145 then mp.commandv('seek',30)
   elseif r-l>=550 and x<l+185 then mp.commandv('cycle','mute') end
  else mp.commandv('cycle','pause') end
 else mp.commandv('cycle','pause') end
 last=mp.get_time();draw()
end,{complex=true})
mp.set_property('osc','no')
mp.add_key_binding('Ctrl+u','neck-update',function()
 mp.command_native_async({name='subprocess',args={'explorer.exe','https://github.com/Dannfdezz/neckplay/releases/latest'},playback_only=false},function() end)
end)
