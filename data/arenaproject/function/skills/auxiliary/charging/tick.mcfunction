########################################################################
## Chiamata da arenaproject:tick/skills                               ##
## Esecutore e posizione: un giocatore che sta caricando              ##
## ap.charging.hold: l'advancement using_item gira a ogni tick in cui ##
## il tasto è premuto e lo rimette a 1 (skills/activations/types/*),  ##
## qui torna a 0. Se lo si trova già a 0 il tasto è stato rilasciato  ##
## (o la mano non tiene più quell'oggetto)                            ##
########################################################################

# Morto, stordito o disarmato: carica persa. Prima del rilascio: stordimento e disarmo tolgono anche la spada di mano
execute if entity @s[tag=round.dead] run return run function arenaproject:skills/auxiliary/charging/finish {to:"cancel"}
execute if score @s ap.effect.stunned matches 0.. run return run function arenaproject:skills/auxiliary/charging/finish {to:"cancel"}
execute if score @s ap.effect.disarmed matches 0.. run return run function arenaproject:skills/auxiliary/charging/finish {to:"cancel"}

# Rilasciato
execute unless score @s ap.charging.hold matches 1.. run return run function arenaproject:skills/auxiliary/charging/finish {to:"release"}
scoreboard players set @s ap.charging.hold 0

# Pieno: si aspetta solo il rilascio
execute if entity @s[tag=charging.full] run return 0

# Prossima carica
scoreboard players remove @s ap.charging.timer 1
execute if score @s ap.charging.timer matches ..0 run function arenaproject:skills/auxiliary/charging/route {to:"next"}
