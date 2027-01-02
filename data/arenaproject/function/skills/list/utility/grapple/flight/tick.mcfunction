####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/tick ##
## Esecutore e posizione: il gancio che tira                      ##
## Macro: i suoi data (ID, speed)                                 ##
## Misura la distanza dall'arrivo, poi: arrivato, sbattuto        ##
## (fermo per 2 tick lontano dall'arrivo) o avanti. Finché il     ##
## giocatore non si è mosso il fermo non conta: col ritardo di    ##
## rete parte qualche tick dopo                                   ##
####################################################################

# Posizioni
$data modify storage arenaproject:game_memory grapple_flight.px set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.py set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.pz set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[2]
$data modify storage arenaproject:game_memory grapple_flight.tx set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.ty set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.tz set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[2]

# Distanza, e avanzamento dall'ultimo tick (ap.counter)
scoreboard players operation @s ap.counter = @s ap.temp3
execute store result score @s ap.temp3 run compute default float arenaproject:skills/grapple/distance 1000
execute if score @s ap.temp matches 1 run scoreboard players operation @s ap.counter = @s ap.temp3
scoreboard players operation @s ap.counter -= @s ap.temp3
execute if score @s ap.counter matches 250.. run tag @s add grapple.moved
execute if score @s ap.counter matches 250.. run scoreboard players set @s ap.temp2 0
execute if score @s ap.counter matches ..249 if entity @s[tag=grapple.moved] run scoreboard players add @s ap.temp2 1
execute if score @s ap.counter matches ..249 if score @s ap.temp matches 12.. run scoreboard players add @s ap.temp2 1

# Arrivato (anche fermo contro uno spigolo a 2 blocchi dall'arrivo)
$execute if score @s ap.temp3 matches ..1200 run return run function arenaproject:skills/list/utility/grapple/flight/arrive {ID:$(ID)}
$execute if score @s ap.temp2 matches 2.. if score @s ap.temp3 matches ..2200 run return run function arenaproject:skills/list/utility/grapple/flight/arrive {ID:$(ID)}
# Muro in anticipo, o viaggio troppo lungo
$execute if score @s ap.temp2 matches 2.. run return run function arenaproject:skills/list/utility/grapple/flight/bump {ID:$(ID)}
$execute if score @s ap.temp matches 80.. run return run function arenaproject:skills/list/utility/grapple/flight/bump {ID:$(ID)}

$function arenaproject:skills/list/utility/grapple/flight/push {ID:$(ID),speed:$(speed)}
