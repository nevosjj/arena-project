#######################################################
## Chiamata da arenaproject:recording/dialog/route   ##
## Esecutore: il giocatore (score ap.temp)           ##
## Statistiche del giocatore p = nevlobby.rec - 200, ##
## tutte le sezioni nella stessa pagina              ##
#######################################################

# Giocatore
scoreboard players operation @s ap.temp = @s nevlobby.rec
scoreboard players remove @s ap.temp 200
execute store result storage arenaproject:recording_view args.p int 1.0 run scoreboard players get @s ap.temp
data remove storage arenaproject:recording_view player
function arenaproject:recording/dialog/pages/player_load with storage arenaproject:recording_view args
execute unless data storage arenaproject:recording_view player run return run function arenaproject:recording/dialog/pages/stats

function arenaproject:recording/dialog/base/notice
data modify storage arenaproject:recording_view dialog.action.action.command set value "/trigger nevlobby.rec set 11"
data modify storage arenaproject:recording_view dialog.title set value [{text:"",color:"gold",bold:true}]
data modify storage arenaproject:recording_view dialog.title[0].text set from storage arenaproject:recording_view player.username
execute if data storage arenaproject:recording_view player{winner:1b} run data modify storage arenaproject:recording_view dialog.title append value {text:" ",extra:[{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"player_list/remove_operator"}]}

# Statistiche (0 dove mancano)
data modify storage arenaproject:recording_view stats set value {melee_inflicted:0,best_combo:0,ability_inflicted:0,summon_damage_inflicted:0,melee_damage_received:0,ability_damage_received:0,total_damage_received:0,damage_halved:0,barrier_absorbed:0,instant_heal_received:0,regen_healed:0,regen_lost:0,total_heal_received:0,total_xp_generated:0,timer_xp_generated:0,melee_xp_generated:0,xp_wasted:0,powerup_picked:0}
data modify storage arenaproject:recording_view stats merge from storage arenaproject:recording_view player.stats
function arenaproject:recording/dialog/pages/player_body with storage arenaproject:recording_view stats

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
