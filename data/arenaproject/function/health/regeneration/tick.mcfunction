#########################################################################################
## Chiamata da arenaproject:root/ticks/main (ogni tick, se stat.regeneration_pool > 0) ##
## Esecutore: il giocatore che rigenera                                                ##
## Scala ap.stat.regeneration_timer: a 0 fa un impulso                                 ##
## (arenaproject:health/regeneration/heal) e lo riporta a                              ##
## ap.stat.regeneration_frequency.                                                     ##
## Timer non impostato = impulso subito (pool appena riempita).                        ##
#########################################################################################

scoreboard players remove @s ap.stat.regeneration_timer 1
execute if score @s ap.stat.regeneration_timer matches 1.. run return fail

scoreboard players operation @s ap.stat.regeneration_timer = @s ap.stat.regeneration_frequency
function arenaproject:health/regeneration/heal
