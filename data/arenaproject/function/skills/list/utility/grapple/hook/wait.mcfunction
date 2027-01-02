####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/tick ##
## Esecutore e posizione: il gancio che ha preso                  ##
## Macro: i suoi data (ID)                                        ##
## Tempo per riattivare (ap.duration.utility del caster), tasto   ##
## rilasciato (grapple.armed). Su un nemico il gancio lo segue    ##
####################################################################

execute if entity @s[tag=grapple.hooked] unless function arenaproject:skills/list/utility/grapple/hook/follow run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

$scoreboard players remove @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] ap.duration.utility 1
$execute unless entity @a[tag=in_game,scores={ap.ID=$(ID),ap.duration.utility=1..}] run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

# Tasto rilasciato
$scoreboard players remove @a[tag=in_game,tag=!grapple.armed,scores={ap.ID=$(ID)},limit=1] ap.grapple.hold 1
$execute as @a[tag=in_game,tag=!grapple.armed,scores={ap.ID=$(ID),ap.grapple.hold=..0},limit=1] at @s run function arenaproject:skills/list/utility/grapple/hook/armed
