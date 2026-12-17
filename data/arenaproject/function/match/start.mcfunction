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

# Squadre vanilla (ap.teamID 1 e 2, da arenaproject:lobby/start): colori della presentazione,
# niente fuoco amico tra alleati (il colpo vanilla non parte, quindi niente advancement del corpo a corpo)
team add ap.team1 "Squadra 1"
team modify ap.team1 color aqua
team add ap.team2 "Squadra 2"
team modify ap.team2 color red
team modify ap.team1 collisionRule never
team modify ap.team2 collisionRule never
team modify ap.team1 friendlyFire false
team modify ap.team2 friendlyFire false
team modify ap.team1 nametagVisibility always
team modify ap.team2 nametagVisibility always
team join ap.team1 @a[tag=in_game,scores={ap.teamID=1}]
team join ap.team2 @a[tag=in_game,scores={ap.teamID=2}]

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