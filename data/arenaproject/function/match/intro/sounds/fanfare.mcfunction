##########################################################
## Chiamata da arenaproject:match/intro/tick            ##
## Esecutore e posizione: chi è sullo stand (giocatori  ##
## e spettatori), sentita solo da lui                   ##
## Fanfara di "Ecco gli sfidanti..." (40 tick, Re       ##
## maggiore), nello stile della rinascita dell'Uovo di  ##
## fenice: tre accordi ribattuti, Sol e La con i        ##
## tamburi, arpeggio di arpa e flauto che sale, trillo  ##
## con i campanelli, accordo finale pieno con fuochi.   ##
## Si fa partire con ap.melody.intro = 0                ##
## Pitch: Re 0.794, Fa# 1.0, Sol 1.059, La 1.189,       ##
## Si 1.335, Do# 1.498, Re 1.587, Mi 1.782, Fa# 2.0     ##
##########################################################

scoreboard players add @s ap.melody.intro 1

# Tre accordi di Re ribattuti (un colpo ogni 3 tick), rullante
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.7
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 1 run playsound entity.firework_rocket.launch voice @s ~ ~ ~ 0.6 0.8
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 4 run playsound block.note_block.snare voice @s ~ ~ ~ 0.7 1.0
execute if score @s ap.melody.intro matches 4 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 4 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 4 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 7 run playsound block.note_block.snare voice @s ~ ~ ~ 0.7 1.0
execute if score @s ap.melody.intro matches 7 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 7 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 7 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189

# Accordo di Sol, campana sul Re alto
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.7
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.bass voice @s ~ ~ ~ 1 1.059
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.059
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.335
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.587
execute if score @s ap.melody.intro matches 10 run playsound block.note_block.bell voice @s ~ ~ ~ 0.8 1.587

# Accordo di La, flauto sul Mi
execute if score @s ap.melody.intro matches 15 run playsound block.note_block.snare voice @s ~ ~ ~ 0.7 1.0
execute if score @s ap.melody.intro matches 15 run playsound block.note_block.bass voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 15 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 15 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.498
execute if score @s ap.melody.intro matches 15 run playsound block.note_block.flute voice @s ~ ~ ~ 1 1.782

# Arpeggio che sale (ogni 2 tick): arpa e flauto, Re Fa# La Re
execute if score @s ap.melody.intro matches 19 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 19 run playsound block.note_block.flute voice @s ~ ~ ~ 0.8 0.794
execute if score @s ap.melody.intro matches 21 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 21 run playsound block.note_block.flute voice @s ~ ~ ~ 0.8 1.0
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.flute voice @s ~ ~ ~ 0.8 1.189
execute if score @s ap.melody.intro matches 25 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.587
execute if score @s ap.melody.intro matches 25 run playsound block.note_block.flute voice @s ~ ~ ~ 0.8 1.587

# Trillo (a ogni tick, come la rinascita): Re, Fa#, La alti, campanelli a 27, 29 e 31
execute if score @s ap.melody.intro matches 27..32 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.587
execute if score @s ap.melody.intro matches 27..32 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 2.0
execute if score @s ap.melody.intro matches 27..32 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.189
execute if score @s ap.melody.intro matches 27 run playsound block.note_block.chime voice @s ~ ~ ~ 0.8 1.0
execute if score @s ap.melody.intro matches 29 run playsound block.note_block.chime voice @s ~ ~ ~ 0.8 1.189
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.chime voice @s ~ ~ ~ 0.8 1.587
execute if score @s ap.melody.intro matches 30 run playsound block.note_block.snare voice @s ~ ~ ~ 0.5 1.2
execute if score @s ap.melody.intro matches 32 run playsound block.note_block.snare voice @s ~ ~ ~ 0.5 1.2

# Accordo finale di Re, pieno: tamburo, basso, arpa, campane, flauto, fuoco d'artificio
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.7
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.587
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.bell voice @s ~ ~ ~ 0.8 1.587
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.bell voice @s ~ ~ ~ 0.8 2.0
execute if score @s ap.melody.intro matches 34 run playsound block.note_block.flute voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 34 run playsound entity.firework_rocket.large_blast voice @s ~ ~ ~ 0.7 1.0
execute if score @s ap.melody.intro matches 37 run playsound entity.firework_rocket.twinkle voice @s ~ ~ ~ 0.6 1.1
execute if score @s ap.melody.intro matches 40.. run scoreboard players reset @s ap.melody.intro
