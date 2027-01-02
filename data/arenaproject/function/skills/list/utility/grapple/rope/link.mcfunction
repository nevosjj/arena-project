#####################################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/init, una volta per tratto ##
## Esecutore e posizione: il giocatore (grapple.owner)                             ##
## Macro: at (a quanti blocchi dal giocatore sta il nodo)                          ##
## Un nodo della corda: un pipistrello invisibile, legato al                       ##
## tratto prima (grapple.holder: il giocatore, poi ogni                            ##
## pipistrello). Un guinzaglio vuole un mob, e uno che cavalca si                  ##
## slega: quindi si muove da solo (rope/tick). Il pipistrello non                  ##
## spinge nessuno ed è grande abbastanza da vedersi da lontano:                    ##
## uno minuscolo sparirebbe a 2 blocchi                                            ##
#####################################################################################

$summon bat ~ ~1 ~ {Tags:["grapple.part","grapple.node","grapple.new_node"],NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b}],data:{at:$(at)}}
scoreboard players operation @e[type=bat,tag=grapple.new_node,distance=..4] ap.ID = @s ap.ID
execute store result entity @e[type=bat,tag=grapple.new_node,distance=..4,limit=1] data.ID int 1 run scoreboard players get @s ap.ID

# Guinzaglio
data modify storage arenaproject:game_memory grapple_leash.UUID set from entity @e[tag=grapple.holder,limit=1] UUID
data modify entity @e[type=bat,tag=grapple.new_node,distance=..4,limit=1] leash set from storage arenaproject:game_memory grapple_leash
data remove storage arenaproject:game_memory grapple_leash

# Il prossimo tratto si lega a questo
tag @e[tag=grapple.holder] remove grapple.holder
tag @e[type=bat,tag=grapple.new_node,distance=..4] add grapple.holder
tag @e[type=bat,tag=grapple.new_node,distance=..4] remove grapple.new_node
