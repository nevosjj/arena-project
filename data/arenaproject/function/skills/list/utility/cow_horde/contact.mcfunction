#################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/tick ##
## Esecutore e posizione: l'evocazione (adulta)                ##
## Nemici che toccano la mucca (box di 1x1.4 blocchi ai suoi   ##
## piedi): giocatori ed evocazioni, anche le mucche nemiche.   ##
## Danno con il flusso delle abilità (targeting/apply_damage), ##
## conseguenze in cow_horde/damage_consequence.                ##
## Restituisce il numero di nemici colpiti (0 = nessuno)       ##
#################################################################

# Round finito: niente contatto
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Fonte (data dell'evocazione, squadra in #source ap.teamID)
function arenaproject:skills/auxiliary/targeting/source

# Selezione
execute positioned ~-0.5 ~ ~-0.5 as @a[tag=in_game,gamemode=!spectator,dx=0,dy=0.4,dz=0] unless score @s ap.teamID = #source ap.teamID run tag @s add target.selected
execute positioned ~-0.5 ~ ~-0.5 as @e[type=interaction,tag=player_summon,dx=0,dy=0.4,dz=0] unless score @s ap.teamID = #source ap.teamID run tag @s add target.selected
execute store result score @s ap.temp if entity @e[tag=target.selected]

# Danno
execute as @e[tag=target.selected] run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource

# Chiusura
function arenaproject:skills/auxiliary/targeting/clear
return run scoreboard players get @s ap.temp
