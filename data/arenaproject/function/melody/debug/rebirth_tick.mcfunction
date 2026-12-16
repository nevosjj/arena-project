##########################################################
## Chiamata da arenaproject:melody/debug/rebirth ||     ##
## se stessa (schedule, ogni tick)                      ##
## Esecutore: il server                                 ##
## Fa avanzare la melodia della rinascita a chi è fuori ##
## partita e la sta provando. Si ferma quando a nessuno ##
## resta lo score (la melodia lo toglie alla fine)      ##
##########################################################

execute as @a[tag=!in_game] if score @s ap.melody.rebirth matches 0.. at @s run function arenaproject:melody/rebirth
execute as @a[tag=!in_game] if score @s ap.melody.rebirth matches 0.. run schedule function arenaproject:melody/debug/rebirth_tick 1t replace
