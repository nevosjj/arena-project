###############################################################
## Chiamata da phoenix_egg/init || phoenix_egg/preview       ##
## Esecutore: il marker (lancio) o il giocatore (anteprima)  ##
## Posizione: i piedi del caster | Rotazione: il suo sguardo ##
## Macro: distance (blocchi interi)                          ##
## Lancio e anteprima fanno la stessa strada, solo in        ##
## orizzontale: si cambia qui e in travel                    ##
###############################################################

# Gittata in terzi di blocco (1 passo = 1/3)
$scoreboard players set @s ap.raycast $(distance)
scoreboard players set @s ap.temp 3
scoreboard players operation @s ap.raycast *= @s ap.temp
scoreboard players reset @s ap.temp

# Mezzo gradino (scale, lastre): i piedi sono già dentro un blocco, si parte dalla cima del gradino
execute if function arenaproject:skills/auxiliary/hitbox_check align y positioned ~ ~1 ~ unless function arenaproject:skills/auxiliary/hitbox_check rotated ~ 0 run return run function arenaproject:skills/list/ultimate/phoenix_egg/travel

execute rotated ~ 0 run function arenaproject:skills/list/ultimate/phoenix_egg/travel
