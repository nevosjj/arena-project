##############################################################
## Chiamata da arenaproject:skills/list/utility/switch/end, ##
## cow_horde/damage_consequence,                            ##
## slime_punch/damage_consequence, o da comando             ##
## Esecutore: il giocatore colpito                          ##
## Macro: duration (tick)                                   ##
## Stordimento: niente movimento, attacchi né abilità (al   ##
## posto degli oggetti ci sono uova di pollo). Le abilità   ##
## già attive continuano, tranne la Canzone del Potere. Se  ##
## ce n'è già uno, vale la durata più lunga                 ##
##############################################################

# Morto per questo stesso colpo: niente effetto
execute if entity @s[tag=round.dead] run return 0

# Disarmo: colpo parato, niente effetto
execute if entity @s[tag=disarm.parried] run return 0

# Già stordito per un tempo uguale o maggiore
$execute if score @s ap.effect.stunned matches $(duration).. run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

# Paperelle (solo se non ci sono già)
execute unless score @s ap.effect.stunned matches 0.. at @s run function arenaproject:effects/stun/ducks/start

$scoreboard players set @s ap.effect.stunned $(duration)

attribute @s minecraft:movement_speed modifier add arenaproject:effect/stunned -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add arenaproject:effect/stunned -1 add_multiplied_total

# Canzone del Potere: si interrompe (prima delle uova, che coprono il vetro della ricarica)
execute if entity @s[tag=power_song.active] run function arenaproject:skills/list/support/power_song/end

# Oggetti
execute if entity @s[tag=energy.activated] run function arenaproject:effects/stun/items

# Feedback
execute at @s run playsound minecraft:item.trident.return voice @a ~ ~ ~ 2 0.8
execute at @s run function arenaproject:head_text/status {id:"stunned",text:"STORDITO",color:"#C62828"}
function arenaproject:health/auxiliary/actionbar
