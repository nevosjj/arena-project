################################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/init                   ##
## Esecutore e posizione: il caster                                           ##
## Macro: data del marker (ID, duration, lock, away, spread)                  ##
## Alza la guardia: finché dura, ogni colpo è annullato e chi lo ha           ##
## causato viene disarmato (arenaproject:skills/list/utility/disarm/parry/*). ##
## Non finisce al primo colpo                                                 ##
## ap.duration.utility -> tick di guardia rimasti                             ##
## game_memory players[].disarm -> dati del disarmo (li toglie clear)         ##
################################################################################

tag @s add disarm.guard
$scoreboard players set @s ap.duration.utility $(duration)
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].disarm set value {lock:$(lock),away:$(away),spread:$(spread)}

# Ben piantato: un colpo parato non sposta (spada e Pugno dello slime spingono anche a danno zero)
attribute @s minecraft:knockback_resistance modifier remove arenaproject:disarm/steady
attribute @s minecraft:explosion_knockback_resistance modifier remove arenaproject:disarm/steady
attribute @s minecraft:knockback_resistance modifier add arenaproject:disarm/steady 1 add_value
attribute @s minecraft:explosion_knockback_resistance modifier add arenaproject:disarm/steady 1 add_value

# Segno visibile
$function arenaproject:skills/list/utility/disarm/guard/summon {ID:$(ID)}

# Feedback
playsound item.armor.equip_iron player @a ~ ~ ~ 2 1.3
playsound item.trident.return player @a ~ ~ ~ 1 1.8
particle crit ~ ~1 ~ 0.4 0.5 0.4 0.05 8 force
function arenaproject:health/auxiliary/actionbar
