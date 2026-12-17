######################################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/die e cow_horde/destroyed ##
## Esecutore e posizione: l'evocazione                                              ##
## Unico feedback della morte: esplosione, fumo, muggito e                          ##
## 3 oggetti (manzo, latte, cuoio). Toglie la mucca visiva                          ##
######################################################################################

# Feedback particellare
particle explosion ~ ~0.7 ~ 0 0 0 0 1 force
particle smoke ~ ~0.7 ~ 0.25 0.25 0.25 0.02 6 force

# Feedback sonoro
playsound entity.generic.explode player @a ~ ~ ~ 0.6 1.4
playsound entity.cow_moody.death neutral @a ~ ~ ~ 1.5 1

# Oggetti
function arenaproject:skills/list/utility/cow_horde/drop {id:"beef"}
function arenaproject:skills/list/utility/cow_horde/drop {id:"milk_bucket"}
function arenaproject:skills/list/utility/cow_horde/drop {id:"leather"}

# Mucca visiva
execute as @e[type=cow,tag=cow_horde.cow,distance=..0.6,sort=nearest,limit=1] run function arenaproject:summon/kill
