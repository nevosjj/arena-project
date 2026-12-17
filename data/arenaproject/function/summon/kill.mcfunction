##############################################################################################
## Chiamata da arenaproject:summon/death, summon/cleanup e dalle abilità (fine durata ecc.) ##
## Esecutore: una parte di evocazione (hitbox, visual, proiettile, mob visivo)              ##
## Rimozione pulita, senza score fantasma.                                                  ##
## Mob visivi (tag summon.mob, es. le mucche di cow_horde): portati 1000 blocchi sotto      ##
## prima del kill, così l'animazione di morte non si vede                                   ##
##############################################################################################

scoreboard players reset @s
# Passeggeri (es. indicatore HP della hitbox)
execute on passengers run kill @s
execute if entity @s[tag=summon.mob] at @s run tp @s ~ ~-1000 ~
kill @s
