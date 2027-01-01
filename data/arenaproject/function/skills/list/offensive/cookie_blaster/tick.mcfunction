#######################################################################
## Chiamata da arenaproject:tick/skills                              ##
## Esecutore e posizione: il biscotto                                ##
## Macro: i suoi data (distance = tick di volo)                      ##
## Prima il nemico, poi il muro: chi ha le spalle al muro va colpito ##
## ap.temp -> tick di volo                                           ##
#######################################################################

scoreboard players add @s ap.temp 1

# Colpo (0.9 più in basso: il targeting misura dai piedi)
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
execute if entity @s[tag=cookie.hit] run return 0

# Contro un blocco, o fine volo
execute if function arenaproject:skills/auxiliary/wall_check run return run function arenaproject:skills/list/offensive/cookie_blaster/end
$execute if score @s ap.temp matches $(distance).. run return run function arenaproject:skills/list/offensive/cookie_blaster/end
