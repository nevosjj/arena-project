##############################################################
## Chiamata da phoenix_egg/destroyed || vanish || hatch_end ##
## Esecutore e posizione: l'evocazione                      ##
## Toglie i block_display del suo uovo (stesso ap.ID)       ##
##############################################################

tag @s add phoenix_egg.current
execute as @e[type=block_display,tag=phoenix_egg.part,distance=..0.1] if score @s ap.ID = @e[type=interaction,tag=phoenix_egg.current,limit=1] ap.ID run function arenaproject:summon/kill
tag @s remove phoenix_egg.current
