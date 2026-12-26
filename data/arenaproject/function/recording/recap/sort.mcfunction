#######################################################################
## Chiamata da arenaproject:recording/recap/player e da sé stessa    ##
## Esecutore: un giocatore in partita                                ##
## Ogni giro sposta la voce più alta da data.hits a sorted, con      ##
## percentuale, colore e icona (come arenaproject:health/recap/rows) ##
#######################################################################

data modify storage arenaproject:recap scan set from storage arenaproject:recap data.hits
scoreboard players set @s ap.temp -1
function arenaproject:health/recap/scan

data modify storage arenaproject:recap pick.percent set compute default integer {type:"minecraft:div",left:{type:"minecraft:mul",inputs:[{type:"minecraft:storage",storage:"arenaproject:recap",path:"pick.damage",fallback:0},100]},right:{type:"minecraft:storage",storage:"arenaproject:recap",path:"data.total",fallback:1}}
data modify storage arenaproject:recap pick merge value {color:"white",icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/iron_sword"}}
function arenaproject:health/recap/icon with storage arenaproject:recap pick
data modify storage arenaproject:recap sorted append from storage arenaproject:recap pick

function arenaproject:recording/recap/sort_remove with storage arenaproject:recap pick
execute if data storage arenaproject:recap data.hits[0] run function arenaproject:recording/recap/sort
