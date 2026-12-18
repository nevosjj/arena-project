########################################################################
## Chiamata dalla init di un'abilità a carica (es. squid_ink), con    ##
## "with entity <marker dell'abilità> data"                           ##
## Esecutore e posizione: il caster                                   ##
## Macro: ID, abilityType, abilityName, chargeTicks                   ##
## ABILITÀ A CARICA: finché tieni premuto compri una carica ogni      ##
## chargeTicks tick, chargeCost XP l'una, fino a maxCharges. La prima ##
## l'ha già pagata l'attivazione (technical.cost).                    ##
## Dati richiesti in technical: chargeTicks, chargeCost (0 = gratis), ##
## maxCharges, chargeSound, chargePitch, chargePitchStep              ##
## L'abilità deve avere, nella sua cartella:                          ##
##   release -> al rilascio, cariche in ap.charging.amount (1..max)   ##
##   cancel  -> carica persa (stordimento o morte)                    ##
## Tutte e due ricevono come macro i data del marker                  ##
########################################################################

# Dati dell'abilità (li toglie charging/finish, o match/clean/macro_tags)
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].charging set from entity @e[type=marker,distance=..4,limit=1,sort=nearest,tag=$(abilityName).marker] data

# Stato. <tipo>.charging: lo legge skills/activations/types/<tipo> per sapere che il tasto è ancora premuto
tag @s add charging.active
$tag @s add $(abilityType).charging
tag @s remove charging.full
scoreboard players set @s ap.charging.amount 1
scoreboard players set @s ap.charging.hold 1
$scoreboard players set @s ap.charging.timer $(chargeTicks)

# Feedback
function arenaproject:skills/auxiliary/charging/route {to:"sound"}
function arenaproject:health/auxiliary/actionbar
