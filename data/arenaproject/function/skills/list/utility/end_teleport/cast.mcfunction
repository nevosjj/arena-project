####################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/init ##
## Esecutore e posizione: il marker "shadow.recursion"            ##
## Percorso fino al muro o alla gittata, poi teletrasporto.       ##
####################################################################

# Gittata in terzi di blocco (1 passo = 1/3)
execute store result score @s ap.raycast run data get entity @s data.range 3

# Percorso (dai piedi: il marker sta al busto)
execute positioned ~ ~-1 ~ run function arenaproject:skills/list/utility/end_teleport/path

# Arrivo (nella posizione finale del marker)
execute at @s run function arenaproject:skills/list/utility/end_teleport/end
