###############################################################
## Chiamata da arenaproject:skills/list/support/portal/find  ##
## Esecutore e posizione: il marker del portale              ##
## Macro: i suoi data (power, duration, name, playerName)    ##
## Teletrasporta il giocatore mantenendo il suo sguardo, poi ##
## lo cura. Feedback per tutti                               ##
###############################################################

# Partenza
execute at @a[tag=portal.traveler,limit=1] run function arenaproject:skills/list/support/portal/burst

# Arrivo
tp @a[tag=portal.traveler,limit=1] ~ ~ ~
function arenaproject:skills/list/support/portal/burst

# Cura
$execute as @a[tag=portal.traveler,limit=1] at @s run function arenaproject:skills/list/support/portal/heal {power:$(power),duration:$(duration),name:"$(name)",playerName:"$(playerName)"}
