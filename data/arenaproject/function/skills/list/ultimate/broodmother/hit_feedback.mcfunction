#############################################################
## Chiamata da arenaproject:summon/hit                     ##
## Esecutore e posizione: l'evocazione colpita             ##
## Suono, critici e lampo rosso del ragno visivo collegato ##
#############################################################

execute if entity @s[tag=broodmother.mother] run playsound entity.spider.hurt hostile @a ~ ~ ~ 1.5 0.7
execute if entity @s[tag=broodmother.child] run playsound entity.spider.hurt hostile @a ~ ~ ~ 1 1.8
particle crit ~ ~0.5 ~ 0.2 0.2 0.2 0.1 4 force

# Danno simulato sul ragno visivo (lampo rosso): out_of_world passa l'Invulnerable, il danno è trascurabile
tag @s add broodmother.hurt
execute as @e[type=#arenaproject:skills/broodmother,tag=broodmother.spider,distance=..3] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.hurt,limit=1] ap.summon.link run damage @s 0.0001 minecraft:out_of_world
tag @s remove broodmother.hurt
