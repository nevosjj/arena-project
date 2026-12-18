#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/setup ##
## Esecutore: l'evocazione appena creata | Posizione: il marker    ##
## Punteggi dell'evocazione (madre e figli):                       ##
## ap.target            -> ap.ID del bersaglio                     ##
## ap.summon.link       -> collega hitbox e ragno                  ##
## ap.counter.ultimate  -> tick al prossimo salto                  ##
## ap.counter.ultimate2 -> tick di volo                            ##
## Il primo salto aspetta un tick: il ragno deve esistere da       ##
## almeno un tick per crescere senza incastrarsi nei muri          ##
#####################################################################

# Evocazione presa in carico
tag @s remove summon.new
tag @s add broodmother.summon
tag @s add broodmother.mother
scoreboard players operation @s ap.target = @e[type=marker,tag=broodmother.marker,distance=..2,sort=nearest,limit=1] ap.target

# Collegamento e ragno
function arenaproject:skills/list/ultimate/broodmother/link
function arenaproject:skills/list/ultimate/broodmother/spider with entity @s data
tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] remove broodmother.this

# Primo salto
scoreboard players set @s ap.counter.ultimate 2
