################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/ ##
## damage_consequence, o da comando                           ##
## Esecutore: il giocatore colpito                            ##
## Macro: duration (tick), source (ap.ID di chi avvelena)     ##
## Veleno: rigenerazione al contrario. Ogni secondo un colpo  ##
## di poisonDamage (arenaproject:match_data mode), a nome di  ##
## chi avvelena. Se ce n'è già uno, vale la durata più lunga  ##
## (la fonte diventa quella nuova solo se rinnova) e il       ##
## secondo in corso continua: rinnovarlo non rimanda il colpo ##
## ap.effect.poisoned    -> tick rimasti                      ##
## ap.effect.poison_next -> tick al prossimo colpo            ##
################################################################

# Morto per questo stesso colpo: niente effetto
execute if entity @s[tag=round.dead] run return 0

# Disarmo: colpo parato, niente effetto
execute if entity @s[tag=disarm.parried] run return 0

# Già avvelenato per un tempo uguale o maggiore
$execute if score @s ap.effect.poisoned matches $(duration).. run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$scoreboard players set @s ap.effect.poisoned $(duration)
$scoreboard players set @s ap.effect.poison_source $(source)
execute unless score @s ap.effect.poison_next matches 1.. run scoreboard players set @s ap.effect.poison_next 20

# Feedback
execute at @s run playsound entity.puffer_fish.flop player @a ~ ~ ~ 1 1.8
function arenaproject:health/auxiliary/actionbar
