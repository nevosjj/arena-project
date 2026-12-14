############################################################
## Chiamata da arenaproject:powerup/types/heal/pick,      ##
## o da comando                                           ##
## Esecutore: il giocatore che riceve la barriera         ##
## Macro: amount (HP), duration (tick)                    ##
## Barriera: i colpi vanno su di lei e non sulla vita     ##
## (effects/barrier/absorb). Il veleno dell'overtime la   ##
## ignora. Non si somma: sostituisce HP e durata di       ##
## quella attuale solo se è maggiore o uguale agli HP che ##
## le restano                                             ##
############################################################

# Quella attuale è più grande: resta
$execute if score @s ap.stat.barrier matches $(amount).. unless score @s ap.stat.barrier matches $(amount) run return 0

$scoreboard players set @s ap.stat.barrier $(amount)
$scoreboard players set @s ap.effect.barrier $(duration)

function arenaproject:health/auxiliary/actionbar

