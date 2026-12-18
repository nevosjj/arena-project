##################################################################
## Chiamata da arenaproject:skills/auxiliary/charging/finish || ##
## arenaproject:match/clean/skill_state                         ##
## Esecutore: il giocatore                                      ##
## Solo tag e score: i dati dell'abilità li tolgono             ##
## charging/forget e match/clean/macro_tags                     ##
##################################################################

tag @s remove charging.active
tag @s remove charging.full
tag @s remove offensive.charging
tag @s remove utility.charging
tag @s remove support.charging
tag @s remove ultimate.charging
scoreboard players reset @s ap.charging.amount
scoreboard players reset @s ap.charging.hold
scoreboard players reset @s ap.charging.timer
