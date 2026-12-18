###################################################################
## Chiamata da arenaproject:tick/skills, dopo il tick delle uova ##
## Esecutore e posizione: un giocatore in attesa di rinascere    ##
## Sicurezza: se il suo uovo non c'è più per un motivo non       ##
## previsto muore davvero. Senza, resterebbe spettatore "in      ##
## vita" e il round non finirebbe mai                            ##
###################################################################

# Il suo uovo c'è ancora
tag @s add phoenix_egg.waiting
execute as @e[type=interaction,tag=phoenix_egg.hatching] if score @s ap.ID = @a[tag=phoenix_egg.waiting,limit=1] ap.ID run tag @s add phoenix_egg.found
tag @s remove phoenix_egg.waiting
execute if entity @e[type=interaction,tag=phoenix_egg.found] run return run tag @e[type=interaction,tag=phoenix_egg.found] remove phoenix_egg.found

function arenaproject:health/deaths/health
