########################################################################
## Chiamata da arenaproject:effects/poison/pulse, al posto del resto  ##
## Esecutore: chi è in guardia, avvelenato                            ##
## Colpo di veleno parato: disarma chi ha avvelenato. Il veleno resta ##
########################################################################

execute store result storage arenaproject:game_memory disarm_parry.ID int 1 run scoreboard players get @s ap.effect.poison_source
function arenaproject:skills/list/utility/disarm/parry/strike
