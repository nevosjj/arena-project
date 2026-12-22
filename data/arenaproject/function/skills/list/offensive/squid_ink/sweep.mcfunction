###################################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/projectile_tick      ##
## Esecutore e posizione: il proiettile                                          ##
## Macro: arenaproject:game_memory ink_path (x, y, z = inizio del tratto, color) ##
## Scia (leggerissima se nera, piena se arcobaleno), poi il colpo a metà tratto  ##
## (0,8 blocchi) e dov'è adesso: un controllo solo a fine tick (1,6 blocchi)     ##
## salterebbe i nemici vicini. Un punto conta solo se il proiettile ci è         ##
## arrivato (i muri lo fermano)                                                  ##
###################################################################################

# Primo tratto, fermato subito da un muro: davanti non c'è spazio per nessuno
$execute if score @s ap.temp matches ..1 positioned $(x) $(y) $(z) unless entity @s[distance=0.8..] run return 0

# Scia arcobaleno
execute if entity @s[tag=squid_ink.rainbow_shot] run function arenaproject:skills/list/offensive/squid_ink/trail with storage arenaproject:game_memory ink_path

# Scia nera: due puntini piccoli (a metà tratto solo dal secondo tick, non davanti agli occhi di chi spara)
$execute if entity @s[tag=!squid_ink.rainbow_shot] if score @s ap.temp matches 2.. positioned $(x) $(y) $(z) if entity @s[distance=0.8..] facing entity @s feet run particle dust{color:$(color),scale:0.5} ^ ^ ^0.8 0.02 0.02 0.02 0 1 force
$execute if entity @s[tag=!squid_ink.rainbow_shot] run particle dust{color:$(color),scale:0.5} ~ ~ ~ 0.02 0.02 0.02 0 1 force

# Colpo, dal punto più vicino (0.9 più in basso: il targeting misura dai piedi)
$execute positioned $(x) $(y) $(z) if entity @s[distance=0.8..] facing entity @s feet positioned ^ ^ ^0.8 positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
execute if entity @s[tag=squid_ink.hit] run return 0
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
