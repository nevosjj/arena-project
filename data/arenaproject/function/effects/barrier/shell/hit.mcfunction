##############################################################################
## Chiamata da arenaproject:effects/barrier/absorb                          ##
## Esecutore e posizione: chi subisce il colpo                              ##
## Macro: ID, playerName (chi ha usato l'abilità, "null" con la spada)      ##
## Lampo dal lato da cui arriva il colpo: chi colpisce con la spada, se no  ##
## la fonte del danno (proiettile, soffio...), se no chi ha usato l'abilità ##
##############################################################################

$execute if score @s ap.melee_damage matches 1.. if entity @a[tag=damage.dealer] facing entity @a[tag=damage.dealer,limit=1] feet rotated ~ 0 run return run function arenaproject:effects/barrier/shell/flash {ID:$(ID)}
$execute if entity @e[tag=target.source,distance=0.3..,limit=1] facing entity @e[tag=target.source,distance=0.3..,limit=1] feet rotated ~ 0 run return run function arenaproject:effects/barrier/shell/flash {ID:$(ID)}
$execute facing entity $(playerName) feet rotated ~ 0 run function arenaproject:effects/barrier/shell/flash {ID:$(ID)}
