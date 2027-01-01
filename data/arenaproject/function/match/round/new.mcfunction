#####################################################
## Chiamata da arenaproject:tick/match_stopwatches ##
## La funzione crea un ambiente per un nuovo round ##
#####################################################

# Sidebar: numero del round
scoreboard players add #round ap.counter 1
function arenaproject:match/display/round

# Una vita in meno a chi ha perso il round (tutta la squadra, vite di squadra: arenaproject:match/round/check_life)
execute as @a[tag=in_game,tag=round.loser] run function arenaproject:match/round/set_lives

# Impostazione oggetti
execute as @a[tag=in_game] run function arenaproject:outfit/clear

# Modalità giusta
gamemode adventure @a[tag=in_game]

# Teletrasporto
function arenaproject:map/teleport with storage arenaproject:map_data current

# Chiusura cancelli
function arenaproject:map/bars with storage arenaproject:map_data current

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

# Cielo della mappa
function arenaproject:sky/normal with storage arenaproject:sky map
stopwatch remove arenaproject:match/round_break

# Fuochi d'artificio dei festeggiamenti ancora in volo (non devono esplodere vicino a nessuno)
execute in arenaproject:world run kill @e[type=firework_rocket,distance=0..]

# Giustiziamenti rimasti (2v2: l'ultimo morto del round può averne uno ancora in corso)
function arenaproject:animation/deaths/general/clean

# Evocazioni del round precedente
function arenaproject:summon/cleanup

# Abilità rimaste attive nel round precedente
# Tutti i marker in partita sono di abilità (solo nella dimensione di Arena)
execute in arenaproject:world run kill @e[type=marker,distance=0..,tag=!nevlobby.melody]
kill @e[type=block_display,tag=slime_punch.splat]
kill @e[type=block_display,tag=cactus_armor.part]
execute as @e[type=item_display,tag=melon_cannon.part] run function arenaproject:skills/list/offensive/melon_cannon/remove
# Zanne cremisi attiva a fine round: spada con portata normale (prima che skill_state tolga il tag)
execute as @a[tag=in_game,tag=crimson_fangs.active] run function arenaproject:skills/auxiliary/sword/give {reach:3.0}
# Disarmato a fine round: spada di nuovo in mano
execute as @a[tag=in_game,scores={ap.effect.disarmed=0..}] run function arenaproject:skills/auxiliary/sword/give {reach:3.0}
execute as @a[tag=in_game] run function arenaproject:match/clean/skill_state

# Storage della selezione (pagina e tipi)
function arenaproject:selection/phase/clean

# Reset
data remove storage arenaproject:game_memory round
# Danni del round, per il riepilogo della morte (arenaproject:health/recap)
data remove storage arenaproject:game_memory players[].recap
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
# Combo di colpi da zero (il record della partita, ap.poststat.best_combo, resta)
scoreboard players set @a[tag=in_game] ap.stat.combo 0
experience set @a[tag=in_game] 0 levels
tag @a[tag=in_game] remove energy.activated
tag @a[tag=in_game,tag=round.dead] remove round.dead
tag @a[tag=in_game,tag=round.loser] remove round.loser
tag @a[tag=in_game,tag=round.winner] remove round.winner
# Aggiornamento vita
execute as @a[tag=in_game] run function arenaproject:match/display/update