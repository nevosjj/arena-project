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

# Aggiorna
scoreboard players display name @s ap.game_display [{"selector":"@s","bold":false,"color":"#b4dadd"}," ",\
    {"score":{name:"@s","objective":"ap.game_display"},"color":"green","bold":false},"",\
    {"atlas":"minecraft:gui","sprite":"mob_effect/regeneration","bold":false}]

# Reimmissione
execute as @s run scoreboard players display numberformat @s ap.game_display blank