#######################################################################
## Chiamata da arenaproject:tick/main                                ##
## Esecutore e posizione: un testo sopra la testa (head_text)        ##
## ap.temp -> tick rimasti. Compare con un piccolo scatto, sale per  ##
## tutta la durata e negli ultimi 8 tick rimpicciolisce e sbiadisce. ##
## Al primo tick non si muove: il client deve prima vederlo nascere. ##
## text_opacity è un byte: da -1 (piena) si può scendere solo fino a ##
## -128 (metà), oltre l'interpolazione passerebbe da 0               ##
#######################################################################

scoreboard players remove @s ap.temp 1
execute if score @s ap.temp matches ..0 run return run kill @s
execute if entity @s[tag=!head_text.seen] run return run tag @s add head_text.seen

# Comparsa e salita (quanto dura la salita: teleport_duration del testo)
execute if entity @s[tag=!head_text.moving] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{scale:[1f,1f,1f]}}
execute if entity @s[tag=!head_text.moving] run tp @s ~ ~0.8 ~
tag @s add head_text.moving

# Scomparsa
execute if score @s ap.temp matches 8 run data merge entity @s {start_interpolation:0,interpolation_duration:8,text_opacity:-128b,transformation:{scale:[0f,0f,0f]}}
