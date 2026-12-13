##########################################################################################
## Chiamata da arenaproject:health/deaths/health || arenaproject:match/events/new_round ##
## Esecutore: il giocatore                                                              ##
## Svuota la pool: quello che restava è perso.                                          ##
##########################################################################################

execute unless score @s ap.stat.regeneration_pool matches 1.. run return fail
execute store result score @s ap.poststat.regen_lost run compute entity @s integer arenaproject:health/regen/drained_lost_stat
scoreboard players reset @s ap.stat.regeneration_pool
scoreboard players reset @s ap.stat.regeneration_timer
