###############################################################
## Chiamata da arenaproject:match/overtime/ring/step         ##
## Macro: arenaproject:game_memory ring (x, z, w, n, dx, dz) ##
## Avvelena chi è fuori dall'anello. Conta l'hitbox: chi     ##
## tocca il bordo è dentro. A qualunque altezza              ##
###############################################################

$execute positioned $(x).0 -64.0 $(z).0 positioned ~-$(w) ~ ~-$(n) as @a[tag=in_game,tag=!round.dead] unless entity @s[dx=$(dx),dy=400,dz=$(dz)] if score @s ap.stat.current_health matches 2.. at @s run function arenaproject:match/overtime/poison
