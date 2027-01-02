#####################################################
## Chiamata da arenaproject:tick/skills            ##
## Esecutore e posizione: il gancio                ##
## Macro: i suoi data (ID, rope, window, duration) ##
## In volo, piantato o mentre tira                 ##
#####################################################

scoreboard players add @s ap.temp 1

# Round finito, o giocatore morto o uscito
$execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
$execute unless entity @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(ID)}] run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

# Viaggio
execute if entity @s[tag=grapple.pulling] run return run function arenaproject:skills/list/utility/grapple/flight/tick with entity @s data

# Corda troppo lunga
$execute unless entity @a[scores={ap.ID=$(ID)},distance=..$(rope)] run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

# Piantato: aspetta la riattivazione
$execute if entity @s[tag=grapple.set] if score @s ap.temp matches $(window).. run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data
execute if entity @s[tag=grapple.set] run return 0

# A vuoto
$execute if score @s ap.temp matches $(duration).. run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

function arenaproject:skills/list/utility/grapple/hook/fly with entity @s data
