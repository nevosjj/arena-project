##########################################################################
## Chiamata da arenaproject:health/deaths/health                        ##
## Esecutore e posizione: il morto (ap.killer = ap.ID di chi lo ha      ##
## ucciso, assente senza uccisore)                                      ##
## Due cose separate:                                                   ##
## - il timer del round: un marker, 40 tick, poi match/round/check_life ##
## - il giustiziamento, solo estetico: animation/deaths/<nome>/start.   ##
##   È quello di chi uccide, in game_memory players[{ID}].execution.    ##
##   Oggi nessuno lo scrive: vale sempre "standard", che è anche        ##
##   quello delle morti senza uccisore                                  ##
## Un giustiziamento ha start (come il morto, il tag death.killer è     ##
## di chi uccide) e tick (come un suo mannequin con il tag death.actor, ##
## vedi general/actor). Le sue entità hanno tutte il tag death.part     ##
##########################################################################

# Timer del round
summon marker ~ ~ ~ {Tags:["death.timer","death.timer_new"]}
scoreboard players set @e[type=marker,tag=death.timer_new] ap.animation 40
execute store result entity @e[type=marker,tag=death.timer_new,limit=1] data.ID int 1 run scoreboard players get @s ap.ID
tag @e[type=marker,tag=death.timer_new] remove death.timer_new

# Uccisore
tag @s add death.victim
execute if score @s ap.killer matches 1.. as @a[tag=in_game] if score @s ap.ID = @a[tag=death.victim,limit=1] ap.killer run tag @s add death.killer
scoreboard players reset @s ap.killer

# Giustiziamento
data modify storage arenaproject:game_memory animationTemp set value {execution:"standard",ID:0}
execute store result storage arenaproject:game_memory animationTemp.ID int 1 run scoreboard players get @a[tag=death.killer,limit=1] ap.ID
function arenaproject:animation/deaths/general/read with storage arenaproject:game_memory animationTemp
function arenaproject:animation/deaths/general/play with storage arenaproject:game_memory animationTemp

# Pulizia
data remove storage arenaproject:game_memory animationTemp
tag @a[tag=death.killer] remove death.killer
tag @s remove death.victim
