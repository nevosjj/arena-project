###################################################################
## Chiamata da arenaproject:tick/skills                          ##
## Esecutore e posizione: l'evocazione (hitbox del ragno)        ##
## La hitbox va sul ragno collegato (stesso ap.summon.link), che ##
## durante la funzione ha il tag broodmother.this.               ##
## In volo: colpo e atterraggio (broodmother/fly).               ##
## A terra: conto alla rovescia del salto (broodmother/rest).    ##
## Poi il ragno guarda il bersaglio (broodmother/face)           ##
###################################################################

tag @s add broodmother.current
execute as @e[type=#arenaproject:skills/broodmother,tag=broodmother.spider] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run tag @s add broodmother.this

# Ragno sparito, o in volo da oltre 10 secondi (caduto fuori dalla mappa)
execute unless entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] run return run function arenaproject:skills/list/ultimate/broodmother/vanish
execute if score @s ap.counter.ultimate2 matches 200.. run return run function arenaproject:skills/list/ultimate/broodmother/vanish

# Hitbox sul ragno
tp @s @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1]

# Stato
execute if entity @s[tag=broodmother.flying] at @s run function arenaproject:skills/list/ultimate/broodmother/fly
execute if entity @s[tag=!broodmother.flying] at @s run function arenaproject:skills/list/ultimate/broodmother/rest

# Sguardo
execute at @s run function arenaproject:skills/list/ultimate/broodmother/face

tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] remove broodmother.this
tag @s remove broodmother.current
