#########################################################
## Chiamata da magnetic_impulse/teleport ||            ##
## lightning_strike/damage_consequence, o da comando   ##
## Esecutore: il giocatore colpito                     ##
## Macro: duration (tick)                              ##
## Immobilizzazione: niente movimento né salto, niente ##
## abilità di movimento (effects/immobilize/check).    ##
## Il knockback sposta lo stesso. Se ce n'è già una,   ##
## vale la durata più lunga                            ##
#########################################################

# Morto per questo stesso colpo: niente effetto
execute if entity @s[tag=round.dead] run return 0

# Disarmo: colpo parato, niente effetto
execute if entity @s[tag=disarm.parried] run return 0

# Già immobilizzato per un tempo uguale o maggiore
$execute if score @s ap.effect.immobilized matches $(duration).. run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$scoreboard players set @s ap.effect.immobilized $(duration)

# -1 add_multiplied_total = x0: resta 0 qualunque altro modificatore ci sia
attribute @s minecraft:movement_speed modifier add arenaproject:effect/immobilized -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add arenaproject:effect/immobilized -1 add_multiplied_total

# Feedback
execute at @s run function arenaproject:head_text/status {id:"immobilized",text:"IMMOBILIZZATO",color:"#7B3FC4"}
function arenaproject:health/auxiliary/actionbar
