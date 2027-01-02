##################################################################
## Chiamata da arenaproject:tick/skills                         ##
## Esecutore e posizione: il gancio                             ##
## Macro: i suoi data (ID, rope, duration)                      ##
## In volo, piantato, su un nemico o mentre lancia il giocatore ##
##################################################################

scoreboard players add @s ap.temp 1

# Round finito, o caster morto o uscito
$execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
$execute unless entity @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(ID)}] run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

# Stordito: perde il gancio, anche in volo
$execute if entity @a[tag=in_game,scores={ap.ID=$(ID),ap.effect.stunned=1..}] run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

# Volo del giocatore, da solo o col nemico
execute if entity @s[tag=grapple.pulling,tag=grapple.hooked] run return run function arenaproject:skills/list/utility/grapple/drag/tick with entity @s data
execute if entity @s[tag=grapple.pulling] run return run function arenaproject:skills/list/utility/grapple/launch/tick with entity @s data

# Corda troppo lunga
$execute unless entity @a[scores={ap.ID=$(ID)},distance=..$(rope)] run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

# Preso: aspetta la riattivazione
execute if entity @s[tag=grapple.set] run return run function arenaproject:skills/list/utility/grapple/hook/wait with entity @s data

# A vuoto
$execute if score @s ap.temp matches $(duration).. run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

function arenaproject:skills/list/utility/grapple/hook/fly with entity @s data
