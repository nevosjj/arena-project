#######################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/summon_cow ##
## Esecutore e posizione: l'evocazione | Macro: i suoi data          ##
## Rotazione: la direzione di marcia                                 ##
## Punteggi dell'evocazione:                                         ##
## ap.duration.utility  -> tick di vita rimasti                      ##
## ap.counter.utility   -> tick alla crescita (a 0 diventa adulta)   ##
## ap.counter.utility2  -> tick al prossimo passo                    ##
## ap.temp              -> esito di cow_horde/check                  ##
## Nata dentro un blocco: esplode subito                             ##
#######################################################################

# Evocazione presa in carico
tag @s remove summon.new
tp @s ~ ~ ~ ~ 0
tag @s add cow_horde.summon

# Tempi
$scoreboard players set @s ap.duration.utility $(duration)
$scoreboard players set @s ap.counter.utility $(growth)
$scoreboard players set @s ap.counter.utility2 $(stepInterval)

# Posto occupato
execute if block ~ ~ ~ #minecraft:slabs[type=bottom] run tag @s add cow_horde.half
execute store result score @s ap.temp run function arenaproject:skills/list/utility/cow_horde/check
execute if score @s ap.temp matches 0 run function arenaproject:skills/list/utility/cow_horde/die
