###################################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/sweep                ##
## Esecutore e posizione: il proiettile arcobaleno                               ##
## Macro: arenaproject:game_memory ink_path (x, y, z = inizio del tratto, color) ##
## Scia colorata lungo il tratto di questo tick (passo 1,6 blocchi), non         ##
## davanti agli occhi di chi spara                                               ##
###################################################################################

$execute if score @s ap.temp matches 2.. positioned $(x) $(y) $(z) if entity @s[distance=0.4..] facing entity @s feet run particle dust{color:$(color),scale:0.9} ^ ^ ^0.4 0.05 0.05 0.05 0 3 force
$execute positioned $(x) $(y) $(z) if entity @s[distance=0.8..] facing entity @s feet run particle dust{color:$(color),scale:0.9} ^ ^ ^0.8 0.05 0.05 0.05 0 3 force
$execute positioned $(x) $(y) $(z) if entity @s[distance=1.2..] facing entity @s feet run particle dust{color:$(color),scale:1.0} ^ ^ ^1.2 0.06 0.06 0.06 0 3 force
$particle dust{color:$(color),scale:1.1} ~ ~ ~ 0.07 0.07 0.07 0 4 force
