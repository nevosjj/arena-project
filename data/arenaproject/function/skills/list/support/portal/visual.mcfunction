################################################################
## Chiamata da arenaproject:tick/skills, dopo portal/tick     ##
## Esecutore e posizione: il marker del portale               ##
## Macro: i suoi data (ID, teamID)                            ##
## Grafica solo per la squadra (ap.teamID), senza spettatori: ##
## cerchio viola a terra, e ogni 50 tick un secondo cerchio   ##
## che salta e rimbalza tre volte, sempre più basso           ##
################################################################

# Il proprietario non c'è più (uscito dalla partita)
$execute unless entity @a[tag=portal.active,scores={ap.ID=$(ID)}] run return run kill @s

# Chi lo vede
$tag @a[tag=in_game,gamemode=!spectator,scores={ap.teamID=$(teamID)}] add portal.viewer

# Cerchio a terra: 6 punti che girano di 10 gradi a tick
scoreboard players add @s ap.temp2 10
execute if score @s ap.temp2 matches 60.. run scoreboard players set @s ap.temp2 0
execute store result storage arenaproject:game_memory portal_view.spin int 1 run scoreboard players get @s ap.temp2

# Cerchio che rimbalza
execute store result storage arenaproject:game_memory portal_view.tick int 1 run scoreboard players add @s ap.counter.support 1
execute if score @s ap.counter.support matches 1..16 run function arenaproject:skills/list/support/portal/bounce {start:0,length:16,height:0.8}
execute if score @s ap.counter.support matches 17..26 run function arenaproject:skills/list/support/portal/bounce {start:16,length:10,height:0.32}
execute if score @s ap.counter.support matches 27..33 run function arenaproject:skills/list/support/portal/bounce {start:26,length:7,height:0.15}
execute if score @s ap.counter.support matches 34..38 run function arenaproject:skills/list/support/portal/bounce {start:33,length:5,height:0.07}
execute if score @s ap.counter.support matches 50.. run scoreboard players set @s ap.counter.support 0

function arenaproject:skills/list/support/portal/circle with storage arenaproject:game_memory portal_view

# Pulizia
tag @a[tag=portal.viewer] remove portal.viewer
data remove storage arenaproject:game_memory portal_view
