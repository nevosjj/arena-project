####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore e posizione: l'evocazione                            ##
## Il ragno (tag broodmother.this) guarda il bersaglio, solo in   ##
## orizzontale. Senza nemici non si gira. Sempre rotate, mai tp:  ##
## il tp azzera la velocità verticale e lo fermerebbe in volo     ##
####################################################################

execute if function arenaproject:skills/list/ultimate/broodmother/aim facing entity @a[tag=broodmother.aim,limit=1] feet run rotate @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1] ~ 0
tag @a[tag=broodmother.aim] remove broodmother.aim
