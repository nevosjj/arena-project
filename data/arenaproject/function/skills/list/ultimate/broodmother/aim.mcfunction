###################################################################
## Chiamata da broodmother/jump e broodmother/face               ##
## Esecutore e posizione: l'evocazione (tag broodmother.current) ##
## Dà il tag broodmother.aim al bersaglio (ap.target). Se non    ##
## c'è più (morto, uscito), il nemico più vicino diventa il      ##
## bersaglio nuovo. Restituisce fail se non c'è nessun nemico.   ##
## Chi chiama toglie broodmother.aim                             ##
###################################################################

# Bersaglio attuale, ancora in campo
execute as @a[tag=in_game,gamemode=!spectator] if score @s ap.ID = @e[type=interaction,tag=broodmother.current,limit=1] ap.target unless score @s ap.teamID = @e[type=interaction,tag=broodmother.current,limit=1] ap.teamID run tag @s add broodmother.aim
execute if entity @a[tag=broodmother.aim] run return 1

# Nemico più vicino
execute as @a[tag=in_game,gamemode=!spectator] unless score @s ap.teamID = @e[type=interaction,tag=broodmother.current,limit=1] ap.teamID run tag @s add broodmother.candidate
tag @a[tag=broodmother.candidate,sort=nearest,limit=1] add broodmother.aim
tag @a[tag=broodmother.candidate] remove broodmother.candidate
execute unless entity @a[tag=broodmother.aim] run return fail
scoreboard players operation @s ap.target = @a[tag=broodmother.aim,limit=1] ap.ID
return 1
