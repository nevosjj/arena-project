#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/setup ##
## Esecutore: l'evocazione appena creata | Posizione: il marker    ##
## Punteggi dell'evocazione (madre e figli):                       ##
## ap.target            -> ap.ID del bersaglio                     ##
## ap.summon.link       -> collega hitbox, ragno visivo e item     ##
## ap.counter.ultimate  -> tick al prossimo salto                  ##
## ap.counter.ultimate2 -> tick di volo                            ##
## Il primo salto parte al prossimo tick                           ##
#####################################################################

# Evocazione presa in carico
tag @s remove summon.new
tag @s add broodmother.summon
tag @s add broodmother.mother
scoreboard players operation @s ap.target = @e[type=marker,tag=broodmother.marker,distance=..2,sort=nearest,limit=1] ap.target

# Collegamento e ragno visivo
function arenaproject:skills/list/ultimate/broodmother/link
function arenaproject:skills/list/ultimate/broodmother/spider with entity @s data

# Primo salto subito
scoreboard players set @s ap.counter.ultimate 1
