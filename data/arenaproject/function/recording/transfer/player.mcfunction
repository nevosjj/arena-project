################################################################
## Chiamata da arenaproject:recording/actions/start_recording ##
## Esecutore: ogni giocatore in partita                       ##
## Crea il suo record e lo aggiunge a                         ##
## actual_match.players                                       ##
################################################################

# ID (solo per trovare le abilità in game_memory) e pid della lobby
data modify storage arenaproject:match_recorder player set value {winner:0b}
execute store result storage arenaproject:match_recorder player.ID int 1.0 run scoreboard players get @s ap.ID
execute store result storage arenaproject:match_recorder player.pid int 1.0 run scoreboard players get @s nevlobby.pid

# Nome
loot replace entity @s enderchest.0 loot arenaproject:recording/player_name
data modify storage arenaproject:match_recorder player.username set from entity @s EnderItems[0].components."minecraft:custom_name".hover_event.name

# Vincitore della partita (tag messo da arenaproject:match/end/win)
execute if entity @s[tag=game.winner] run data modify storage arenaproject:match_recorder player.winner set value 1b

# Statistiche
function arenaproject:recording/transfer/totals
function arenaproject:recording/transfer/stats

# Abilità
function arenaproject:recording/transfer/abilities with storage arenaproject:match_recorder player

# Inserimento (senza ID: vale solo per questa partita)
data remove storage arenaproject:match_recorder player.ID
data modify storage arenaproject:match_recorder actual_match.players append from storage arenaproject:match_recorder player
data remove storage arenaproject:match_recorder player
