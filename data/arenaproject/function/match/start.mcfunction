# Booleana match attivo
scoreboard players set #match ap.bool 1

# Gamerule della partita (la lobby li rimette a true in nevlobby:api/match_end)
gamerule log_admin_commands false
gamerule send_command_feedback false

# Pulizia inventario
execute as @a[tag=in_game] run function arenaproject:outfit/clear

# Morti vanilla (arenaproject:match/round/vanilla_death): si rinasce nella propria stanza di spawn, contatore da zero
execute as @a[tag=in_game] at @s run spawnpoint @s ~ ~ ~
scoreboard players reset @a[tag=in_game] ap.deaths

# Conteggio stopwatch
stopwatch create arenaproject:match/first_timer
stopwatch create arenaproject:match/sound

# Punteggio timer
scoreboard players set #match ap.counter 60

# Bossbar timer
bossbar add arenaproject:match/timer [{"text":"Selezione...","color":"light_purple"}]
bossbar set arenaproject:match/timer style notched_10
bossbar set arenaproject:match/timer color white
bossbar set arenaproject:match/timer max 60
bossbar set arenaproject:match/timer players @a[tag=in_game]
bossbar set arenaproject:match/timer value 60
bossbar set arenaproject:match/timer visible true

# Sidebar
function arenaproject:match/display/setup
execute as @a[tag=in_game] run function arenaproject:match/display/update

# Team
team add in_game "In gioco"
team modify in_game collisionRule never
team modify in_game color red
team modify in_game friendlyFire true
team modify in_game nametagVisibility always
team join in_game @a[tag=in_game]

# Quantità giocatori
execute as @a[tag=in_game] run scoreboard players add #match ap.player.amount 1

# Inserimento tag di selezione
tag @a[tag=in_game] add selecting
tag @a[tag=in_game] add must_select.offensive
tag @a[tag=in_game] add must_select.utility
tag @a[tag=in_game] add must_select.support
tag @a[tag=in_game] add must_select.ultimate
scoreboard players set @a[tag=in_game] ap.counter.selection 0

# Inserimento score
scoreboard players set @a[tag=in_game] ap.recent_damage 0

# Selezione abilità: trigger, NPC nelle stanze di spawn, Hub (dopo i tag di selezione)
function arenaproject:selection/phase/start