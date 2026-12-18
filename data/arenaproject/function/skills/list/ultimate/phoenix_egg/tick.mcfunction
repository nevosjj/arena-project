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

# Rotazione lenta (3° a tick), ciclo di 30 tick
scoreboard players add @s ap.animation 1
execute if score @s ap.animation matches 30.. run scoreboard players set @s ap.animation 0
execute if score @s ap.animation matches 0 run function arenaproject:skills/list/ultimate/phoenix_egg/spin
execute if score @s ap.animation matches 10 run function arenaproject:skills/list/ultimate/phoenix_egg/spin
execute if score @s ap.animation matches 20 run function arenaproject:skills/list/ultimate/phoenix_egg/spin

# Fascia di fumo e fiamme (la hitbox gira insieme all'uovo)
execute rotated as @s run rotate @s ~3 0
execute rotated as @s run function arenaproject:skills/list/ultimate/phoenix_egg/band

# Sottofondo
execute if score @s ap.animation matches 0 run playsound block.lava.ambient player @a ~ ~ ~ 1 1.8

# Melodia dell'evocazione
execute if score @s ap.melody.phoenix matches 0.. run function arenaproject:skills/list/ultimate/phoenix_egg/melody

# Rinascita in corso
execute if entity @s[tag=phoenix_egg.hatching] run return run function arenaproject:skills/list/ultimate/phoenix_egg/hatch with entity @s data

# Fine durata
scoreboard players remove @s ap.counter.ultimate 1
execute if score @s ap.counter.ultimate matches ..0 run function arenaproject:skills/list/ultimate/phoenix_egg/vanish
