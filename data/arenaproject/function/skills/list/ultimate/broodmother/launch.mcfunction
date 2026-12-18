##################################################################
## Chiamata da broodmother/jump e broodmother/setup_child       ##
## Esecutore e posizione: l'evocazione                          ##
## Rotazione: la direzione del lancio | Macro: motion (come i   ##
## biscotti: motion / 10 blocchi per tick)                      ##
## Spara il ragno (tag broodmother.this). Il moto lo calcola la ##
## hitbox e il ragno lo copia: il passo di 0.1 blocchi di       ##
## set_motion potrebbe infilare il ragno in un muro             ##
##################################################################

# Moto
$function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}
data modify entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1] Motion set from entity @s Motion
# La hitbox torna al suo posto solo dopo la copia: il tp azzera la velocità verticale
tp @s ~ ~ ~

# Casa del ragno qui: con home_radius 0 l'AI non trova posti dove passeggiare (vale entro 11 blocchi)
data modify storage arenaproject:game_memory broodmother.home set value [I;0,0,0]
execute store result storage arenaproject:game_memory broodmother.home[0] int 1 run data get entity @s Pos[0]
execute store result storage arenaproject:game_memory broodmother.home[1] int 1 run data get entity @s Pos[1]
execute store result storage arenaproject:game_memory broodmother.home[2] int 1 run data get entity @s Pos[2]
data modify entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1] home_pos set from storage arenaproject:game_memory broodmother.home
data remove storage arenaproject:game_memory broodmother.home

# Stato: in volo
tag @s add broodmother.flying
scoreboard players set @s ap.counter.ultimate2 0
