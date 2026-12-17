####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/land ##
## Esecutore: un figlio appena atterrato dal lancio               ##
## Diventa un'evocazione vera: si può colpire. I colpi presi in   ##
## volo (NBT attack) non contano                                  ##
####################################################################

tag @s remove broodmother.launch
data remove entity @s attack
tag @s add player_summon
execute at @s run playsound entity.spider.ambient hostile @a ~ ~ ~ 1 1.8
