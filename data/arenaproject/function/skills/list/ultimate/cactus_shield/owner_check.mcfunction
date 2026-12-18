###################################################
## Chiamata da arenaproject:tick/skills          ##
## Esecutore e posizione: il marker dell'abilità ##
## Macro: i suoi data (ID)                       ##
## Il caster non c'è più (uscito dalla partita)  ##
###################################################

$execute unless entity @a[tag=cactus_shield.active,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/ultimate/cactus_shield/remove {ID:$(ID)}
