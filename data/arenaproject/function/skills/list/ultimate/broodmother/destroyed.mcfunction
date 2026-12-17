##############################################################
## Chiamata da arenaproject:summon/destroyed                ##
## Esecutore e posizione: l'evocazione (piedi hitbox)       ##
## Ucciso da colpi o abilità (la hitbox la toglie           ##
## arenaproject:summon/death). La madre esplode e si divide ##
## (broodmother/brood), un figlio sparisce con poco. Toglie ##
## ragno visivo e item del salto collegati                  ##
##############################################################

tag @s add broodmother.dying
execute as @e[type=spider,tag=broodmother.spider,distance=..8] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.dying,limit=1] ap.summon.link run tag @s add broodmother.dead_part
execute as @e[type=item,tag=broodmother.carrier,distance=..8] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.dying,limit=1] ap.summon.link run tag @s add broodmother.dead_part

# Madre: esplosione, melodia e figli
execute if entity @s[tag=broodmother.mother] run function arenaproject:skills/list/ultimate/broodmother/brood

# Figlio: poco
execute if entity @s[tag=broodmother.child] run particle cloud ~ ~0.3 ~ 0.15 0.1 0.15 0.02 6 force
execute if entity @s[tag=broodmother.child] run playsound entity.spider.death hostile @a ~ ~ ~ 1 1.8

# Pezzi collegati
execute as @e[tag=broodmother.dead_part] run function arenaproject:summon/kill
tag @s remove broodmother.dying
