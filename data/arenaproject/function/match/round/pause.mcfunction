################################################################################
## Chiamata da arenaproject:match/round/check_life                            ##
## La funzione crea un stopwatch di 5 secondi prima di passare al nuovo round ##
## annunciando chi ha vinto (round.winner, tutta la squadra)                  ##
################################################################################

# Ferma l'overtime
function arenaproject:match/overtime/stop

# Ferma i potenziamenti (e i berserk attivi)
function arenaproject:powerup/logic/clean

# Barriere: spariscono a fine round, anche a chi ha vinto
execute as @a[tag=in_game] run function arenaproject:effects/barrier/end

# Anti-camp: contorno tolto a fine round
execute as @a[tag=in_game] run function arenaproject:match/anticamp/reset

# Registrazione: fine del round
function arenaproject:recording/rounds/end

# Ricariche ferme fino al prossimo round (ripartono in arenaproject:match/round/end_selection)
# Senza questo il tick da 1 secondo continuava a scalare timer resettati (valori negativi)
tag @a[tag=in_game] remove utility_down
tag @a[tag=in_game] remove support_down
tag @a[tag=in_game] remove ultimate_down
scoreboard players reset @a[tag=in_game] ap.cooldown.utility_timer
scoreboard players reset @a[tag=in_game] ap.cooldown.support_timer
scoreboard players reset @a[tag=in_game] ap.cooldown.ultimate_timer

# Interazioni con le entità di nuovo normali fino al prossimo round (tolte in arenaproject:match/round/end_selection)
execute as @a[tag=in_game] run attribute @s minecraft:entity_interaction_range base set 3.0

# Stopwatch
stopwatch create arenaproject:match/round_break

# Tag round.winner e round.loser: già messi da arenaproject:match/round/team_check (squadre intere)

# Sidebar: un pallino in più a chi ha vinto il round
scoreboard players add @a[tag=round.winner] ap.round.wins 1
execute as @a[tag=in_game] run function arenaproject:match/display/update

# Festeggiamenti (arenaproject:match/fireworks/launch): i vincitori non subiscono le esplosioni dei fuochi
# d'artificio, che toglierebbero cuori vanilla (le vite). I perdenti sono in spettatore
effect give @a[tag=round.winner] resistance 6 4 true

# Annuncia vincitore
playsound minecraft:block.beacon.power_select ui @a[predicate=arenaproject:in_arena] ~ ~ ~ 10 1
title @a[predicate=arenaproject:in_arena] times 10 40 10
# Più vincitori (2v2): nomi separati da virgole, verbo al plurale
title @a[predicate=arenaproject:in_arena] title [{"selector":"@a[tag=round.winner]","bold":true,"color":"#b1def8"}]
execute store result score #winners ap.temp if entity @a[tag=round.winner]
execute if score #winners ap.temp matches ..1 run title @a[predicate=arenaproject:in_arena] subtitle [{"text":"ha vinto il round!","color":"gray","bold":false}]
execute if score #winners ap.temp matches 2.. run title @a[predicate=arenaproject:in_arena] subtitle [{"text":"hanno vinto il round!","color":"gray","bold":false}]
scoreboard players reset #winners ap.temp
title @a[predicate=arenaproject:in_arena] actionbar [{"text":"il round è vinto da ","color":"gray","bold":false},{"selector":"@a[tag=round.winner]","color":"aqua","bold":true},{"text":"!","color":"gray","bold":false}]