#############################################################
## Chiamata da arenaproject:match/overtime/ring/draw       ##
## Macro: arenaproject:game_memory ring                    ##
## (pw, pe, pn, ps, sx, sy, sz, xa, xb, za, zb)            ##
## Le pareti scorrono fino alla nuova posizione in 20 tick ##
#############################################################

# Parete nord, da dentro
$data merge entity @e[type=text_display,tag=overtime.ring.n_in,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(xa)f,0f,-$(pn)f],scale:[$(sx)f,$(sy)f,1f]}}
# Parete nord, da fuori
$data merge entity @e[type=text_display,tag=overtime.ring.n_out,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(xb)f,0f,-$(pn)f],scale:[$(sx)f,$(sy)f,1f]}}
# Parete sud, da dentro
$data merge entity @e[type=text_display,tag=overtime.ring.s_in,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(xb)f,0f,$(ps)f],scale:[$(sx)f,$(sy)f,1f]}}
# Parete sud, da fuori
$data merge entity @e[type=text_display,tag=overtime.ring.s_out,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(xa)f,0f,$(ps)f],scale:[$(sx)f,$(sy)f,1f]}}
# Parete ovest, da dentro
$data merge entity @e[type=text_display,tag=overtime.ring.w_in,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-$(pw)f,0f,$(zb)f],scale:[$(sz)f,$(sy)f,1f]}}
# Parete ovest, da fuori
$data merge entity @e[type=text_display,tag=overtime.ring.w_out,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-$(pw)f,0f,$(za)f],scale:[$(sz)f,$(sy)f,1f]}}
# Parete est, da dentro
$data merge entity @e[type=text_display,tag=overtime.ring.e_in,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(pe)f,0f,$(za)f],scale:[$(sz)f,$(sy)f,1f]}}
# Parete est, da fuori
$data merge entity @e[type=text_display,tag=overtime.ring.e_out,limit=1] {start_interpolation:0,interpolation_duration:20,transformation:{translation:[$(pe)f,0f,$(zb)f],scale:[$(sz)f,$(sy)f,1f]}}
