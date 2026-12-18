####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick ##
## Esecutore e posizione: l'evocazione, in attesa della rinascita ##
## Macro: i suoi data (ID)                                        ##
## Lava che esce dall'uovo e particelle di enchant che ci         ##
## arrivano da tutte le parti. A 0 il proprietario rinasce        ##
####################################################################

scoreboard players remove @s ap.counter.ultimate2 1

# Lava
particle lava ~ ~0.7 ~ 0.2 0.2 0.2 0 1 force

# Enchant: la "velocità" è la distanza da cui parte, poi vola verso il punto (che il client abbassa di 1,2 blocchi).
# Ferma negli ultimi tick, se no arriverebbe a uovo già schiuso
execute if score @s ap.counter.ultimate2 matches 10.. run particle enchant ~ ~1.8 ~ 0.1 0.1 0.1 2.5 10 force

# Schiusa
execute if score @s ap.counter.ultimate2 matches 1.. run return 0
$execute as @a[tag=in_game,tag=phoenix_egg.rebirth,scores={ap.ID=$(ID)},limit=1] positioned ~ ~-1 ~ run function arenaproject:skills/list/ultimate/phoenix_egg/rebirth with storage arenaproject:ability_data/ultimate skills[{meta:{abilityName:"phoenix_egg"}}].technical
function arenaproject:skills/list/ultimate/phoenix_egg/hatch_end
