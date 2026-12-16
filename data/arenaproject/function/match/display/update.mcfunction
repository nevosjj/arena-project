###################################################################################
## Chiamata da arenaproject:health/math/incoming_damage || incoming_heal         ##
## || arenaproject:health/deaths/health || arenaproject:health/regeneration/heal ##
## || arenaproject:match/round/new || arenaproject:match/overtime/poison         ##
## || arenaproject:admin/main/heal_all                                           ##
## Aggiornamento informazioni del display giocatore usando gli storage.          ##
## Se il giocatore è morto mostra "MORTO" al posto della vita.                   ##
###################################################################################

# Impostazione vita
scoreboard players operation @s ap.game_display = @s ap.stat.current_health

# Giocatore morto
execute if entity @s[tag=round.dead] run return run function arenaproject:match/display/dead
execute if score @s ap.stat.current_health matches ..0 run return run function arenaproject:match/display/dead

# Clear temporaneo
execute as @s run scoreboard players display numberformat @s ap.game_display

# Aggiorna: nome, vita, pallini dei round vinti (arenaproject:match/display/dots)
function arenaproject:match/display/dots
function arenaproject:match/display/row with storage arenaproject:game_memory sidebarDots
data remove storage arenaproject:game_memory sidebarDots

# Reimmissione
execute as @s run scoreboard players display numberformat @s ap.game_display blank