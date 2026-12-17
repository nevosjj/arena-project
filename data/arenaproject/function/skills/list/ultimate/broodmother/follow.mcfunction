####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore e posizione: l'evocazione (posizione nuova)          ##
## Il ragno visivo collegato va sulla hitbox, girato verso il     ##
## bersaglio (solo in orizzontale). Senza nemici non si gira      ##
####################################################################

execute as @e[type=spider,tag=broodmother.spider,distance=..8] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run tag @s add broodmother.this

execute if function arenaproject:skills/list/ultimate/broodmother/aim facing entity @a[tag=broodmother.aim,limit=1] feet rotated ~ 0 run tp @e[type=spider,tag=broodmother.this,limit=1] ~ ~ ~ ~ ~
execute unless entity @a[tag=broodmother.aim] run tp @e[type=spider,tag=broodmother.this,limit=1] ~ ~ ~

tag @a[tag=broodmother.aim] remove broodmother.aim
tag @e[type=spider,tag=broodmother.this] remove broodmother.this
