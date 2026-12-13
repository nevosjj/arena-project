## Caso base
execute if score @s ap.duration.utility matches ..0 run return run function arenaproject:skills/list/utility/tornado/end with entity @s data

# Aggiornamento punteggi
scoreboard players remove @s ap.duration.utility 1
scoreboard players remove @s ap.counter.utility 1
scoreboard players remove @s ap.counter.utility2 1

# Controllo suono
execute if score @s ap.counter.utility2 matches ..0 run function arenaproject:skills/list/utility/tornado/sound with entity @s data

# Controllo danni
execute if score @s ap.counter.utility matches ..0 run function arenaproject:skills/list/utility/tornado/damage with entity @s data

# Rotazione e feedback visivo
function arenaproject:skills/list/utility/tornado/rotation with entity @s data

# Disorientamento proiettili
$execute as @e[tag=projectile,distance=..$(range)] run data modify entity @s Motion[1] set value 2.5