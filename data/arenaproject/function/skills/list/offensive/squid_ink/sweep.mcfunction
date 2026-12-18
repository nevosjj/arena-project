###################################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/projectile_tick      ##
## Esecutore e posizione: il proiettile                                          ##
## Macro: arenaproject:game_memory ink_path (x, y, z = inizio del tratto, color) ##
## Scia, poi il colpo a metà tratto (0,9 blocchi) e dov'è adesso: un             ##
## controllo solo a fine tick (1,8 blocchi) salterebbe i nemici vicini.          ##
## Un punto conta solo se il proiettile ci è arrivato (i muri lo fermano)        ##
###################################################################################

# Primo tratto, fermato subito da un muro: davanti non c'è spazio per nessuno
$execute if score @s ap.temp matches ..1 positioned $(x) $(y) $(z) unless entity @s[distance=0.8..] run return 0

# Scia (non davanti agli occhi di chi spara)
$execute if score @s ap.temp matches 2.. positioned $(x) $(y) $(z) if entity @s[distance=0.45..] facing entity @s feet run particle dust{color:$(color),scale:0.9} ^ ^ ^0.45 0.05 0.05 0.05 0 3 force
$execute positioned $(x) $(y) $(z) if entity @s[distance=0.9..] facing entity @s feet run particle dust{color:$(color),scale:0.9} ^ ^ ^0.9 0.05 0.05 0.05 0 3 force
$execute positioned $(x) $(y) $(z) if entity @s[distance=1.35..] facing entity @s feet run particle dust{color:$(color),scale:1.0} ^ ^ ^1.35 0.06 0.06 0.06 0 3 force
$particle dust{color:$(color),scale:1.1} ~ ~ ~ 0.07 0.07 0.07 0 4 force

# Colpo, dal punto più vicino (0.9 più in basso: il targeting misura dai piedi)
$execute positioned $(x) $(y) $(z) if entity @s[distance=0.9..] facing entity @s feet positioned ^ ^ ^0.9 positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
execute if entity @s[tag=squid_ink.hit] run return 0
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
