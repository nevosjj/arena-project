##############################################################
## Chiamata da arenaproject:tick/skills                     ##
## Esecutore e posizione: l'evocazione (hitbox dell'uovo)   ##
## Macro: i suoi data (ID)                                  ##
## L'uovo sparisce se il proprietario non c'è più o è morto ##
## davvero. Durante la rinascita la durata è ferma          ##
##############################################################

# Proprietario uscito dalla partita, o morto senza rinascita (comandi admin, morti vanilla)
$execute unless entity @a[tag=in_game,scores={ap.ID=$(ID)}] run return run function arenaproject:skills/list/ultimate/phoenix_egg/vanish
$execute if entity @a[tag=in_game,tag=round.dead,tag=!phoenix_egg.rebirth,scores={ap.ID=$(ID)}] run return run function arenaproject:skills/list/ultimate/phoenix_egg/vanish

# Ciclo di 60 tick: un su e giù completo, due impulsi
scoreboard players add @s ap.animation 1
execute if score @s ap.animation matches 60.. run scoreboard players set @s ap.animation 0

# Rotazione lenta (3° a tick) e ondeggiamento, ogni 5 tick
execute store result score @s ap.temp run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:5}
execute if score @s ap.temp matches 0 run function arenaproject:skills/list/ultimate/phoenix_egg/spin
scoreboard players reset @s ap.temp

# Impulso: anello di fiamme e battito, ogni 30 tick
execute if score @s ap.animation matches 0 run function arenaproject:skills/list/ultimate/phoenix_egg/pulse
execute if score @s ap.animation matches 30 run function arenaproject:skills/list/ultimate/phoenix_egg/pulse

# Melodia dell'evocazione
execute if score @s ap.melody.phoenix matches 0.. run function arenaproject:skills/list/ultimate/phoenix_egg/melody

# Rinascita in corso
execute if entity @s[tag=phoenix_egg.hatching] run return run function arenaproject:skills/list/ultimate/phoenix_egg/hatch with entity @s data

# Fine durata
scoreboard players remove @s ap.counter.ultimate 1
execute if score @s ap.counter.ultimate matches ..0 run function arenaproject:skills/list/ultimate/phoenix_egg/vanish
