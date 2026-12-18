################################################################
## Chiamata da arenaproject:skills/activations/flow/marker    ##
## Esecutore e posizione: il caster                           ##
## Pugno carico: il marker dell'abilità resta vivo con i suoi ##
## data, e quando il pugno va a segno diventa il volo         ##
## (slime_punch/flight/*)                                     ##
################################################################

function arenaproject:skills/list/utility/slime_punch/setup with entity @e[type=marker,tag=slime_punch.marker,tag=!slime_punch.flight,distance=..2,limit=1,sort=nearest] data
tag @s add slime_punch.active

# Feedback
playsound entity.puffer_fish.blow_up voice @a ~ ~ ~ 2 0.7
playsound entity.slime.squish voice @a ~ ~ ~ 2 0.6
particle item_slime ~ ~1 ~ 0.4 0.6 0.4 0 30 force

function arenaproject:health/auxiliary/actionbar
