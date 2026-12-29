#######################################################
## Chiamata da arenaproject:tick/skills              ##
## Esecutore: una scritta sopra una spada            ##
## Proprietario uscito o non più disarmato: sparisce ##
#######################################################

execute store result storage arenaproject:game_memory disarm_check.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/disarm/sword/label_owner with storage arenaproject:game_memory disarm_check
data remove storage arenaproject:game_memory disarm_check
