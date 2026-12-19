###################################################################################
## Chiamata da arenaproject:tick/main (ogni tick, se stat.regeneration_pool > 0) ##
## Esecutore: il giocatore che rigenera                                          ##
## Scala ap.stat.regeneration_timer: a 0 fa un impulso                           ##
## (arenaproject:health/regeneration/heal) e lo riporta a                        ##
## ap.stat.regeneration_frequency.                                               ##
## Timer non impostato = impulso subito (pool appena riempita).                  ##
###################################################################################

# Rosa pastello (stesso modello di arenaproject:effects/slow/tick). A round finito non cura: niente particelle
execute unless data storage arenaproject:game_memory round{ended:1b} at @s run particle entity_effect{color:[0.969,0.714,0.824,0.40]} ~ ~1 ~ 0.05 0.5 0.05 0.05 1 force

scoreboard players remove @s ap.stat.regeneration_timer 1
execute if score @s ap.stat.regeneration_timer matches 1.. run return fail

scoreboard players operation @s ap.stat.regeneration_timer = @s ap.stat.regeneration_frequency
function arenaproject:health/regeneration/heal
