####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick ##
## Esecutore e posizione: l'evocazione, ogni 10 tick              ##
## +30° a ogni pezzo: il client li spalma su 10 tick              ##
## (teleport_duration), quindi la rotazione è continua            ##
####################################################################

tag @s add phoenix_egg.current
execute as @e[type=block_display,tag=phoenix_egg.part,distance=..0.1] if score @s ap.ID = @e[type=interaction,tag=phoenix_egg.current,limit=1] ap.ID at @s run rotate @s ~30 0
tag @s remove phoenix_egg.current
