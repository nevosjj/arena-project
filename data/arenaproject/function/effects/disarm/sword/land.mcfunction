###############################################################################
## Chiamata da arenaproject:effects/disarm/sword/tick                        ##
## Esecutore e posizione: la spada appena arrivata | Macro: i suoi data (ID) ##
## Si pianta a terra; sopra compare la scritta (testo: sword/label)          ##
###############################################################################

tag @s add disarm.landed
scoreboard players set @s ap.temp 0

# Suoni: metallo, e la freccia che si pianta
playsound entity.arrow.hit player @a ~ ~ ~ 2 0.8
playsound item.trident.hit_ground player @a ~ ~ ~ 1.5 1.3
playsound block.anvil.land player @a ~ ~ ~ 0.4 2
particle crit ~ ~-0.45 ~ 0.1 0 0.1 0.2 10 force

# Scritta
summon text_display ~ ~0.95 ~ {Tags:["summon.part","disarm.label","disarm.new"],billboard:"center",alignment:"center",shadow:1b,background:0,see_through:0b,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.7f,0.7f,0.7f]},text:""}
scoreboard players operation @e[type=text_display,tag=disarm.new,distance=..2] ap.ID = @s ap.ID
$scoreboard players reset @a[tag=in_game,scores={ap.ID=$(ID)}] ap.disarm.shown
tag @e[type=text_display,tag=disarm.new,distance=..2] remove disarm.new
