##########################################################################
## Chiamata da arenaproject:health/types/ability_damage ||              ##
## melee_damage (dopo il danno, già annullato dalle difese: la          ##
## cura non va sprecata a vita piena) ||                                ##
## arenaproject:effects/{disarm,immobilize,poison,slow,stun,weakness}/* ##
## || freeze_breath/damage_consequence (effetto annullato)              ##
## Esecutore: il giocatore con Favore Stellare                          ##
## Si rompe una stella: una per il danno e una per ogni effetto,        ##
## anche dello stesso colpo. A round finito non si consumano            ##
##########################################################################

execute if data storage arenaproject:game_memory round{ended:1b} run return 0

execute store result storage arenaproject:game_memory stellar_absorb.ID int 1 run scoreboard players get @s ap.ID
execute at @s run function arenaproject:skills/list/support/stellar_favor/consume with storage arenaproject:game_memory stellar_absorb
data remove storage arenaproject:game_memory stellar_absorb
