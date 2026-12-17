##############################################################
## Chiamata da arenaproject:skills/activations/flow/marker  ##
## Esecutore e posizione: il caster                         ##
## Il bersaglio l'ha già scelto il raycast della condizione ##
## (tag ultimate.skill_target.<ID>): il ragno madre nasce   ##
## ai piedi del caster e salta subito                       ##
##############################################################

# Feedback sonoro
playsound entity.evoker.prepare_summon hostile @a ~ ~ ~ 1.5 0.7
playsound entity.spider.ambient hostile @a ~ ~ ~ 2 0.5

# Setup (il marker muore alla fine: il ragno è un'evocazione autonoma)
execute as @e[type=marker,distance=..2,limit=1,sort=nearest,tag=broodmother.marker] run function arenaproject:skills/list/ultimate/broodmother/setup with entity @s data
