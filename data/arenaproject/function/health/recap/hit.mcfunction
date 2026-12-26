#######################################################################
## Chiamata da arenaproject:health/math/incoming_damage, dopo aver   ##
## tolto la vita (colpo > 0)                                         ##
## Esecutore: chi subisce il danno                                   ##
## Macro: damageFeedback (abilitySource, playerName)                 ##
## Riepilogo della morte: segna il colpo in arenaproject:game_memory ##
## players[].recap {total, count, hits:[{who, what, damage, count}], ##
## killer}. Un elemento di hits per ogni coppia giocatore e fonte.   ##
## I colpi presi dalla barriera non contano: non tolgono vita.       ##
## Riparte da zero a ogni round (arenaproject:match/round/new)       ##
#######################################################################

data modify storage arenaproject:game_memory recap set value {who:"Sconosciuto",what:"Spada",how:"la spada"}
execute store result storage arenaproject:game_memory recap.ID int 1 run scoreboard players get @s ap.ID
execute store result storage arenaproject:game_memory recap.damage int 1 run scoreboard players get @s ap.incoming_damage

# Abilità (nome dell'attaccante e della fonte) o spada (attaccante: tag damage.dealer)
$execute if score @s ap.ability_damage matches 1.. run data modify storage arenaproject:game_memory recap merge value {who:"$(playerName)",what:"$(abilitySource)",how:"$(abilitySource)"}
execute unless score @s ap.ability_damage matches 1.. as @a[tag=damage.dealer,limit=1] store result storage arenaproject:game_memory recap.dealer int 1 run scoreboard players get @s ap.ID
execute if data storage arenaproject:game_memory recap.dealer run function arenaproject:health/recap/dealer with storage arenaproject:game_memory recap

function arenaproject:health/recap/add with storage arenaproject:game_memory recap

# Colpo mortale
execute if score @s ap.stat.current_health matches ..0 run function arenaproject:health/recap/killer with storage arenaproject:game_memory recap
data remove storage arenaproject:game_memory recap
