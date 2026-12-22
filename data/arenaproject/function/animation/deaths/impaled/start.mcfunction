############################################################
## Chiamata da arenaproject:animation/deaths/general/play ##
## Esecutore e posizione: il morto                        ##
## Impalato: la testa salta in alto, dal terreno spunta   ##
## una stalagmite che la infilza, la testa scivola giù    ##
## lungo la punta sanguinando, poi la stalagmite rientra  ##
## e se la porta via.                                     ##
## Attore: un marker posato sul terreno sotto il morto    ##
## (general/ground). Testa e stalagmite sono display      ##
## fermi nel punto del marker (distanza 0.1): si muovono  ##
## con translation                                        ##
############################################################

particle poof ~ ~0.9 ~ 0.25 0.45 0.25 0.06 20 force
playsound entity.chicken.egg player @a ~ ~ ~ 1.5 0.5

summon marker ~ ~ ~ {Tags:["death.part","death.actor","death.imp_new"],data:{execution:"impaled",t:0}}
scoreboard players set @e[type=marker,tag=death.imp_new] ap.temp 0
execute as @e[type=marker,tag=death.imp_new] at @s run function arenaproject:animation/deaths/general/ground
scoreboard players set @e[type=marker,tag=death.imp_new] ap.animation 0
execute at @e[type=marker,tag=death.imp_new,limit=1] run function arenaproject:animation/deaths/impaled/summon
function arenaproject:animation/deaths/general/dress
tag @e[type=marker,tag=death.imp_new] remove death.imp_new
