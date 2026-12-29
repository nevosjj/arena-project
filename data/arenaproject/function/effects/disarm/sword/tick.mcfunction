###########################################################################
## Chiamata da arenaproject:tick/skills, dopo disarm/tick                ##
## Esecutore e posizione: una spada volata via | Macro: i suoi data (ID) ##
## ap.temp -> tick di volo, poi tick da quando è piantata                ##
## Proprietario non più disarmato, o uscito: sparisce                    ##
###########################################################################

$execute unless entity @a[tag=in_game,scores={ap.ID=$(ID),ap.effect.disarmed=0..}] run return run function arenaproject:effects/disarm/sword/remove

scoreboard players add @s ap.temp 1
execute if entity @s[tag=disarm.landed] run return run function arenaproject:effects/disarm/sword/sway

# Volo: 20 tick
function arenaproject:effects/disarm/sword/fly
execute if score @s ap.temp matches 20.. at @s run function arenaproject:effects/disarm/sword/land with entity @s data
