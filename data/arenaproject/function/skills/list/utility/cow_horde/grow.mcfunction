#######################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/tick       ##
## Esecutore e posizione: l'evocazione                               ##
## Fine della fase innocua: la mucca diventa adulta e la             ##
## hitbox prende la misura da adulta (adultWidth, adultHeight).      ##
## Più veloce: speed e probe diventano adultSpeed e adultProbe       ##
## (probe = adultSpeed + metà larghezza: il muso non entra nei muri) ##
#######################################################################

tag @s add cow_horde.adult
function arenaproject:skills/list/utility/cow_horde/resize with entity @s data
data modify entity @s data.speed set from entity @s data.adultSpeed
data modify entity @s data.probe set from entity @s data.adultProbe

# Mucca visiva: crescendo accanto a un gradino il gioco la sposta, quindi torna subito sulla hitbox
tag @e[type=cow,tag=cow_horde.cow,distance=..0.1,sort=nearest,limit=1] add cow_horde.mine
execute as @e[type=cow,tag=cow_horde.mine,limit=1] run data merge entity @s {Age:0}
tp @e[type=cow,tag=cow_horde.mine,limit=1] ~ ~ ~
tag @e[type=cow,tag=cow_horde.mine] remove cow_horde.mine

# Feedback
playsound entity.cow_moody.hurt neutral @a ~ ~ ~ 1.5 1
