################################################################################
## Chiamata da arenaproject:match/round/check_life                            ##
## La funzione crea un stopwatch di 5 secondi prima di passare al nuovo round ##
## annunciando chi ha vinto                                                   ##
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

# Distribuzione tag
# Perdente
tag @s add round.loser
# Vincitore
execute as @a[tag=in_game] unless score @s ap.death matches 1.. run tag @s add round.winner

# Sidebar: un pallino in più a chi ha vinto il round
scoreboard players add @a[tag=round.winner] ap.round.wins 1
execute as @a[tag=in_game] run function arenaproject:match/display/update

# Festeggiamenti (arenaproject:match/fireworks/launch): i vincitori non subiscono le esplosioni dei fuochi
# d'artificio, che toglierebbero cuori vanilla (le vite). Il perdente è in spettatore
effect give @a[tag=round.winner] resistance 6 4 true

# Annuncia vincitore
playsound minecraft:block.beacon.power_select ui @a ~ ~ ~ 10 1
title @a times 10 40 10
title @a title [{"selector":"@a[tag=round.winner,limit=1,sort=nearest]","bold":true,"color":"#b1def8"}]
title @a subtitle [{"text":"ha vinto il round!","color":"gray","bold":false}]
title @a actionbar [{"text":"il round è vinto da ","color":"gray","bold":false},{"selector":"@a[tag=round.winner,limit=1]","color":"aqua","bold":true},{"text":"!","color":"gray","bold":false}]