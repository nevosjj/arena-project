####################################################################
## Chiamata da arenaproject:health/recap/show e da sé stessa      ##
## Esecutore: il morto                                            ##
## Ogni giro sceglie la fonte con più danni tra quelle rimaste in ##
## data.hits, ne scrive la riga e la toglie                       ##
####################################################################

data modify storage arenaproject:recap scan set from storage arenaproject:recap data.hits
scoreboard players set @s ap.temp -1
function arenaproject:health/recap/scan

# Percentuale sul totale e icona
data modify storage arenaproject:recap pick.percent set compute default integer {type:"minecraft:div",left:{type:"minecraft:mul",inputs:[{type:"minecraft:storage",storage:"arenaproject:recap",path:"pick.damage",fallback:0},100]},right:{type:"minecraft:storage",storage:"arenaproject:recap",path:"data.total",fallback:1}}
data modify storage arenaproject:recap pick merge value {color:"white",icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/iron_sword"}}
function arenaproject:health/recap/icon with storage arenaproject:recap pick

function arenaproject:health/recap/row with storage arenaproject:recap pick
execute if data storage arenaproject:recap data.hits[0] run function arenaproject:health/recap/rows
