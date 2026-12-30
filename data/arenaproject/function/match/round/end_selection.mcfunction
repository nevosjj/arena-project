# Rimozione cancelli
function arenaproject:map/open with storage arenaproject:map_data current

# Ricarica iniziale (prima dei vetri: arenaproject:skills/activations/flow/unavailable ne legge i secondi)
scoreboard players set @a[tag=in_game] ap.cooldown.support_timer 5
scoreboard players set @a[tag=in_game] ap.cooldown.utility_timer 5
execute as @a[tag=in_game] run scoreboard players operation @s ap.cooldown.ultimate_timer = @s ap.cooldown.ultimate
tag @a[tag=in_game] add utility_down
tag @a[tag=in_game] add support_down
tag @a[tag=in_game] add ultimate_down

# Distribuzione oggetti da combattimento
execute as @a[tag=in_game] run function arenaproject:outfit/clear
execute as @a[tag=in_game] run function arenaproject:skills/auxiliary/sword/give {reach:3.0}
execute as @a[tag=in_game] run function arenaproject:skills/activations/flow/unavailable {hotbarIndex:1,skillTYPE_txt:"utility",glassItem:"red_stained_glass_pane",glassName:"IN RICARICA",glassColor:"red"}
execute as @a[tag=in_game] run function arenaproject:skills/activations/flow/unavailable {hotbarIndex:2,skillTYPE_txt:"support",glassItem:"red_stained_glass_pane",glassName:"IN RICARICA",glassColor:"red"}
execute as @a[tag=in_game] run function arenaproject:skills/activations/flow/unavailable {hotbarIndex:3,skillTYPE_txt:"ultimate",glassItem:"red_stained_glass_pane",glassName:"IN RICARICA",glassColor:"red"}

# Niente interazioni con le entità durante il round (le interaction delle evocazioni bloccavano la guardia della spada)
# La portata degli attacchi viene da attack_range solo sulla spada (arenaproject:skills/auxiliary/sword/give): abilità e vetri non colpiscono
# Torna a 3.0 a fine round (arenaproject:match/round/pause, arenaproject:match/end/cleanup)
execute as @a[tag=in_game] run attribute @s minecraft:entity_interaction_range base set 0.0

# Rimozione orologio
stopwatch remove arenaproject:match/first_timer
stopwatch remove arenaproject:match/break
stopwatch remove arenaproject:match/sound
stopwatch remove arenaproject:map/opening

# Reset
scoreboard players reset #match ap.counter
scoreboard players reset #match ap.temp

# Rimozione bossbar
bossbar remove arenaproject:match/timer

# Aggiunta orologio overtime (non se un admin l'ha tolto: arenaproject:admin/main/no_overtime)
execute unless data storage arenaproject:game_memory adminOff{overtime:1b} run stopwatch create arenaproject:match/overtime

# Ciclo dei potenziamenti (non se un admin li ha tolti: arenaproject:admin/main/no_powerups)
execute unless data storage arenaproject:game_memory adminOff{powerups:1b} run function arenaproject:powerup/logic/start

# Registrazione: inizio del round
function arenaproject:recording/rounds/start

# Feedback
tellraw @a[predicate=arenaproject:in_arena] [{"text":"ʀᴏᴜɴᴅ ","color":"red","bold":true},{"score":{"name":"#round","objective":"ap.counter"},"color":"red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Combattete!","color":"gray","bold":false}]
execute as @a[predicate=arenaproject:in_arena] at @s run playsound entity.ender_dragon.ambient voice @s ~ ~ ~ 1 0.9

# Permesso all'energia ai giocanti
tag @a[tag=in_game] add energy.activated

# Rimozione tag selezione
tag @a[tag=in_game] remove selecting
tag @a[tag=in_game] remove must_select.offensive
tag @a[tag=in_game] remove must_select.utility
tag @a[tag=in_game] remove must_select.support
tag @a[tag=in_game] remove must_select.ultimate