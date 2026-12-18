#######################################################################
## Chiamata da charging/tick (attraverso route), ogni chargeTicks    ##
## Esecutore e posizione: il giocatore che carica                    ##
## Macro: dati dell'abilità (chargeTicks, chargeCost, maxCharges...) ##
## Compra una carica. Al massimo, o senza XP per un'altra: PIENO,    ##
## si sente il clack una volta sola e si aspetta il rilascio         ##
#######################################################################

# Pieno
$execute if score @s ap.charging.amount matches $(maxCharges).. run return run function arenaproject:skills/auxiliary/charging/full
$execute unless score @s ap.experience_level matches $(chargeCost).. run return run function arenaproject:skills/auxiliary/charging/full

# Pagamento
$function arenaproject:experience/remove {abilityCost:$(chargeCost)}

# Carica
scoreboard players add @s ap.charging.amount 1
$scoreboard players set @s ap.charging.timer $(chargeTicks)

# Feedback
$function arenaproject:skills/auxiliary/charging/sound {chargeSound:"$(chargeSound)",chargePitch:$(chargePitch),chargePitchStep:$(chargePitchStep)}
function arenaproject:health/auxiliary/actionbar
