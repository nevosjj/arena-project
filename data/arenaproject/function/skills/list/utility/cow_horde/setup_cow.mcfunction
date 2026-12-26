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

# Nata dentro una lastra, una scala o un blocco basso: si appoggia sopra, con la mucca visiva
tag @e[type=cow,tag=cow_horde.cow,distance=..0.1,sort=nearest,limit=1] add cow_horde.mine
execute if score @s[tag=cow_horde.half] ap.temp matches 1 align y run tp @s ~ ~0.5 ~
execute if score @s ap.temp matches 2 align y run tp @s ~ ~1 ~
execute if score @s[tag=!cow_horde.half] ap.temp matches 3 align y run tp @s ~ ~1 ~
execute if score @s[tag=cow_horde.half] ap.temp matches 3 align y run tp @s ~ ~1.5 ~
execute at @s run tp @e[type=cow,tag=cow_horde.mine,limit=1] ~ ~ ~
tag @e[type=cow,tag=cow_horde.mine] remove cow_horde.mine

# Muro
execute if score @s ap.temp matches 0 at @s run function arenaproject:skills/list/utility/cow_horde/die
