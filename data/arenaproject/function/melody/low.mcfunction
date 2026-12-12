##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Vita bassa: rintocco grave, poi tre battiti del      ##
## warden appena crescenti (7 tick)                     ##
##########################################################

scoreboard players add @s ap.melody.low 1
execute if score @s ap.melody.low matches 1 run playsound block.note_block.chime voice @s ~ ~ ~ 1 0
execute if score @s ap.melody.low matches 3 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.low matches 5 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.1
execute if score @s ap.melody.low matches 7 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.2
execute if score @s ap.melody.low matches 7.. run scoreboard players reset @s ap.melody.low
