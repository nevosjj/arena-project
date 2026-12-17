################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/ ##
## damage_consequence, o da comando                           ##
## Esecutore: il giocatore colpito                            ##
## Macro: duration (tick), source (ap.ID di chi avvelena)     ##
## Veleno: rigenerazione al contrario. Ogni secondo un colpo  ##
## di poisonDamage (arenaproject:match_data mode), a nome di  ##
## chi avvelena. Se ce n'è già uno, vale la durata più lunga  ##
## (la fonte diventa quella nuova solo se rinnova)            ##
################################################################

# Già avvelenato per un tempo uguale o maggiore
$execute if score @s ap.effect.poisoned matches $(duration).. run return 0

$scoreboard players set @s ap.effect.poisoned $(duration)
$scoreboard players set @s ap.effect.poison_source $(source)

# Feedback
execute at @s run playsound entity.puffer_fish.flop player @a ~ ~ ~ 1 1.8
function arenaproject:health/auxiliary/actionbar
