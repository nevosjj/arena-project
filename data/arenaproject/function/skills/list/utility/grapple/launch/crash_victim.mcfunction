#####################################################################
## Chiamata da grapple/launch/crash_find                           ##
## Esecutore: un gancio su un nemico | Macro: i suoi data (victim) ##
#####################################################################

$execute if entity @a[tag=grapple.crashed,scores={ap.ID=$(victim)}] run tag @s add grapple.crash_hook
