########################################################################################
## Chiamata da arenaproject:skills/list/offensive/cookie_blaster/spawn e da sé stessa ##
## Esecutore: il marker dell'abilità | Score ap.temp = proiettili rimasti             ##
## Evoca un proiettile per ciclo.                                                     ##
########################################################################################

# Caso base
execute if score @s ap.temp matches ..0 run return fail

# proiettile
summon item ~ ~ ~ {PickupDelay:32767,Invulnerable:1b,Tags:["projectile","cookie.projectile","new.projectile"],Item:{id:"minecraft:cookie",count:1}}

# --i
scoreboard players remove @s ap.temp 1

# Ricorsione
function arenaproject:skills/list/offensive/cookie_blaster/recursion
