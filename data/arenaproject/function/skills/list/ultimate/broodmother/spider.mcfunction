####################################################################
## Chiamata da broodmother/setup_mother e broodmother/setup_child ##
## Esecutore e posizione: l'evocazione | Macro: scale             ##
## Ragno visivo: NoAI, muto, invulnerabile, senza loot, con lo    ##
## stesso ap.summon.link. Tag summon.part (cleanup) e summon.mob  ##
## (sparisce senza animazione di morte, arenaproject:summon/kill) ##
####################################################################

$summon spider ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",attributes:[{id:"minecraft:scale",base:$(scale)}],Tags:["summon.part","summon.mob","broodmother.spider","broodmother.new_spider"]}
scoreboard players operation @e[type=spider,tag=broodmother.new_spider,distance=..0.1,limit=1] ap.summon.link = @s ap.summon.link
tag @e[type=spider,tag=broodmother.new_spider] remove broodmother.new_spider
