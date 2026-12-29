############################################################################
## Chiamata da arenaproject:tick/skills                                   ##
## Esecutore e posizione: una fetta | Macro: i suoi data (teamID, range)  ##
## A terra gira su se stessa e la raccoglie il giocatore più vicino della ##
## squadra di chi ha lanciato, se non è già a 100 XP. Lampeggia negli     ##
## ultimi 3s                                                              ##
############################################################################

scoreboard players remove @s ap.temp 1
execute if score @s ap.temp matches ..0 run return run function arenaproject:skills/list/offensive/melon_cannon/remove

# In aria
execute unless entity @s[tag=melon_cannon.landed] run return run function arenaproject:skills/list/offensive/melon_cannon/slice/fall

# Raccolta
$tag @a[tag=in_game,tag=!round.dead,gamemode=!spectator,distance=..$(range),scores={ap.teamID=$(teamID),ap.experience_level=..99},sort=nearest,limit=1] add melon_cannon.eater
execute if entity @a[tag=melon_cannon.eater] run return run function arenaproject:skills/list/offensive/melon_cannon/slice/collect with entity @s data

# Grafica
tp @s ~ ~ ~ ~6 0
execute if score @s ap.temp matches ..60 run function arenaproject:skills/list/offensive/melon_cannon/slice/blink
