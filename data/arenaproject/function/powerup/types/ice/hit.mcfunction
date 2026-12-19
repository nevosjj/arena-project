##############################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt    ##
## Esecutore: il giocatore colpito con la spada             ##
## Macro: arenaproject:match_data mode.powerups[ice] (slow, ##
## weakness, hitDuration)                                   ##
## A ogni colpo le durate ripartono, le percentuali non si  ##
## sommano tra un colpo e l'altro                           ##
##############################################################

$function arenaproject:effects/slow/apply {power:$(slow),duration:$(hitDuration)}
$function arenaproject:effects/weakness/renew {power:$(weakness),duration:$(hitDuration),source:"ice"}

# Feedback
execute at @s run particle block{block_state:"minecraft:packed_ice"} ~ ~1 ~ 0.2 0.5 0.2 0.1 15 force
execute at @s run playsound entity.player.hurt_freeze player @a ~ ~ ~ 1 1.4
