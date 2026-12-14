##############################################################
## Chiamata da arenaproject:match/overtime/ring/start       ##
## Macro: arenaproject:game_memory ring (x, y, z)           ##
## 8 text_display nell'angolo del blocco centrale: un testo ##
## si vede solo da davanti, quindi ogni parete ne ha 2      ##
## (_in da dentro, _out da fuori). Posizione e misura delle ##
## pareti le dà ring/draw. background: ARGB 0x59D91E1E      ##
##############################################################

$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.n_in"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.n_out"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.s_in"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.s_out"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.w_in"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,0.70710677f,0f,0.70710677f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.w_out"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,-0.70710677f,0f,0.70710677f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.e_in"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,-0.70710677f,0f,0.70710677f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
$summon text_display $(x).0 $(y).0 $(z).0 {Tags:["overtime.ring","overtime.ring.e_out"],text:" ",background:1507401246,billboard:"fixed",view_range:4f,brightness:{sky:15,block:15},interpolation_duration:20,transformation:{left_rotation:[0f,0.70710677f,0f,0.70710677f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
