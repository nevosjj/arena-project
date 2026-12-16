#####################################################
## Chiamata da arenaproject:tick/match_stopwatches ##
## La funzione crea un ambiente per un nuovo round ##
#####################################################

# Sidebar: numero del round
scoreboard players add #round ap.counter 1
function arenaproject:match/display/round

# Impostazione nuova vita dei giocatori morti
$execute as @a[tag=in_game] if score @s ap.death matches 1.. run attribute @s max_health base set $(newLives)

# Impostazione oggetti
execute as @a[tag=in_game] run function arenaproject:outfit/clear

# Modalità giusta
gamemode adventure @a[tag=in_game]

# Teletrasporto
function arenaproject:map/teleport with storage arenaproject:map_data/1v1 temporary

# Chiusura cancelli
function arenaproject:map/bars with storage arenaproject:map_data/1v1 temporary

# Stopwatch apertura cancelli
stopwatch create arenaproject:match/break
stopwatch create arenaproject:match/sound

# Punteggio timer
scoreboard players set #match ap.counter 10

# Bossbar
bossbar add arenaproject:match/timer [{"text":"Apertura","color":"red"}]
bossbar set arenaproject:match/timer color red
bossbar set arenaproject:match/timer max 10
bossbar set arenaproject:match/timer players @a[tag=in_game]
bossbar set arenaproject:match/timer value 10
bossbar set arenaproject:match/timer visible true

# Rimozione overtime (stopwatch, punteggi e testo, nel caso fosse scattato durante la pausa)
function arenaproject:match/overtime/stop
stopwatch remove arenaproject:match/round_break

# Fuochi d'artificio dei festeggiamenti ancora in volo (non devono esplodere vicino a nessuno)
kill @e[type=firework_rocket]

# Evocazioni del round precedente
function arenaproject:summon/cleanup

# Abilità rimaste attive nel round precedente
# Tutti i marker in partita sono di abilità
kill @e[type=marker]
kill @e[type=block_display,tag=bone_shield.visual]
# Zanne cremisi attiva a fine round: spada con portata normale (prima che skill_state tolga il tag)
execute as @a[tag=in_game,tag=crimson_fangs.active] run function arenaproject:skills/auxiliary/sword/give {reach:3.0}
execute as @a[tag=in_game] run function arenaproject:match/clean/skill_state

# Pulizia di game_memory: dati della pausa e dello scudo osseo (macro_tags toglie
# bone_shield.id<ID>, ma il compound bone_shield vuoto restava e teneva in vita lo storage)
data remove storage arenaproject:game_memory roundbreakTemp
data remove storage arenaproject:game_memory bone_shield

# Storage della selezione (pagina e tipi)
function arenaproject:selection/phase/clean

# Reset
scoreboard players reset #round_ended
scoreboard players reset @a ap.death
scoreboard players reset @a ap.cooldown.support_timer
scoreboard players reset @a ap.cooldown.utility_timer
scoreboard players reset @a ap.cooldown.ultimate_timer
# Tag di ricarica (già tolti in arenaproject:match/round/pause, qui per ricariche ripartite durante la pausa)
tag @a[tag=in_game] remove utility_down
tag @a[tag=in_game] remove support_down
tag @a[tag=in_game] remove ultimate_down
scoreboard players reset @a ap.player.hearts
# Rigenerazione: la pool rimasta si perde
execute as @a[tag=in_game] run function arenaproject:health/regeneration/remove
execute as @a[tag=in_game] run scoreboard players operation @s ap.stat.current_health = @s ap.stat.max_health

# Rimozione permessi energia
scoreboard players set @a[tag=in_game] ap.experience_timer 0
scoreboard players set @a[tag=in_game] ap.experience_level 0
scoreboard players set @a[tag=in_game] ap.experience_combo 0
experience set @a[tag=in_game] 0 levels
tag @a[tag=in_game] remove energy.activated
tag @a[tag=in_game,tag=round.dead] remove round.dead
tag @a[tag=in_game,tag=round.loser] remove round.loser
tag @a[tag=in_game,tag=round.winner] remove round.winner
# Aggiornamento vita
execute as @a[tag=in_game] run function arenaproject:match/display/update