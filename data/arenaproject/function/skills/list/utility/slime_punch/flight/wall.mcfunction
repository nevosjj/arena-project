##########################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/flight/step ##
## Esecutore: il marker | Posizione: la vittima                         ##
## Rotazione: la direzione del volo                                     ##
## Restituisce 1 se sbatte contro un muro (#minecraft:blocks_motion).   ##
## Davanti al centro del corpo: basta arrivarci (0.6 blocchi dal        ##
## corpo); così strisciare lungo un muro non conta. Di lato (spigoli,   ##
## stipiti) conta solo se il volo si è fermato o è tornato indietro     ##
##########################################################################

# Davanti
execute positioned ~ ~0.6 ~ if block ^ ^ ^0.5 #minecraft:blocks_motion run return 1
execute positioned ~ ~0.6 ~ if block ^ ^ ^0.9 #minecraft:blocks_motion run return 1
execute positioned ~ ~1.5 ~ if block ^ ^ ^0.5 #minecraft:blocks_motion run return 1
execute positioned ~ ~1.5 ~ if block ^ ^ ^0.9 #minecraft:blocks_motion run return 1

# Fermo: due tick senza avanzare, oppure rimbalzato indietro
execute if score @s ap.temp3 matches 20.. run scoreboard players set @s ap.temp2 0
execute if score @s ap.temp3 matches ..19 run scoreboard players add @s ap.temp2 1
execute if score @s ap.temp matches ..2 run return 0
execute if score @s ap.temp2 matches ..0 run return 0
execute if score @s ap.temp2 matches 1 unless score @s ap.temp3 matches ..-50 run return 0

# Spigoli
execute positioned ~ ~0.1 ~ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^0.28 ^0.1 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^-0.28 ^0.1 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^0.28 ^1 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^-0.28 ^1 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^0.28 ^1.7 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
execute positioned ^-0.28 ^1.7 ^ if block ^ ^ ^0.7 #minecraft:blocks_motion run return 1
return 0
