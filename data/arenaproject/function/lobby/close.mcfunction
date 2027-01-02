######################################################################
## Chiamata da nevlobby:api/call_close (API close, a                ##
## fine partita), arenaproject:lobby/abort                          ##
## Chiude l'arena: toglie la mappa, i dati di setup e               ##
## arenaproject:lobby match (partita annullata).                    ##
## Spegne il tick di Arena (arenaproject:lobby active)              ##
## e toglie le entità che solo il tick farebbe sparire.             ##
## Si può chiamare più volte (arenaproject:match/end/cleanup toglie ##
## già gli stessi storage a fine partita)                           ##
######################################################################

# Entità che spariscono da sole solo con il tick: testi di danni e cure, biscotti e inchiostro in volo, meloni e angurie, stelle, barriere, spade di Disarmo, giustiziamenti
kill @e[type=text_display,tag=feedback_text]
kill @e[type=text_display,tag=head_text]
kill @e[type=block_display,tag=selection.panel]
kill @e[type=item,tag=cookie.projectile]
kill @e[type=item,tag=squid_ink.projectile]
execute as @e[type=item_display,tag=melon_cannon.part] run function arenaproject:skills/list/offensive/melon_cannon/remove
execute as @e[tag=grapple.part] run function arenaproject:skills/list/utility/grapple/remove
execute as @e[tag=stellar_favor.part] run function arenaproject:skills/list/support/stellar_favor/star/remove
execute as @e[tag=barrier.part] run function arenaproject:effects/barrier/shell/drop
execute as @e[type=item_display,tag=barrier.shard] run function arenaproject:effects/barrier/shell/drop
execute as @e[type=item_display,tag=disarm.sword] run function arenaproject:effects/disarm/sword/remove
execute as @e[type=text_display,tag=disarm.label] run function arenaproject:effects/disarm/sword/remove
execute as @e[type=item_display,tag=disarm.blade] run function arenaproject:effects/disarm/sword/remove
function arenaproject:animation/deaths/general/clean

# Anello dell'overtime
function arenaproject:match/overtime/ring/stop

# Presentazione (testi giganti) e stand della vittoria (mannequin, orologio, nomi, tag)
function arenaproject:match/intro/stop
kill @e[type=mannequin,tag=ap.stand.winner]
stopwatch remove arenaproject:match/stand
data remove storage arenaproject:stand winners
tag @a remove ap.finalist
tag @a remove ap.champion
tag @a remove ap.spectator

# Squadre vanilla (se la lobby libera l'arena senza passare da arenaproject:match/end/cleanup)
team remove ap.team1
team remove ap.team2

# Mappa (e stand: sta nella stessa zona)
execute in arenaproject:world run fill -25 20 -25 27 66 26 air

# Comandi admin della partita (overtime e potenziamenti tolti)
data remove storage arenaproject:game_memory adminOff

# Dati di setup
data remove storage arenaproject:match_recorder actual_match
data remove storage arenaproject:map_data current
data remove storage arenaproject:map_data list
data remove storage arenaproject:match_data mode
data remove storage arenaproject:match_data id
data remove storage arenaproject:ability_data/offensive skills
data remove storage arenaproject:ability_data/support skills
data remove storage arenaproject:ability_data/utility skills
data remove storage arenaproject:ability_data/ultimate skills

# Dati della partita per il risultato (restano se la partita è annullata)
data remove storage arenaproject:lobby match

# Arena libera: arenaproject:tick/gate non chiama più tick/main
data remove storage arenaproject:lobby active
