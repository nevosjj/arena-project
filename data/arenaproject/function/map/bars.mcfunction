# Inserimento cancelli con le macro

# Niente chat: bastano il suono e la bossbar della selezione
execute as @a[tag=in_game] at @s run playsound block.iron_door.close voice @s ~ ~ ~ 10 0.9
$fill $(bars1) $(mapBars) replace air
$fill $(bars2) $(mapBars) replace air