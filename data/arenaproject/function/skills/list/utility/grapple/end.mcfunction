###################################################################
## Chiamata da grapple/snap || grapple/hook/tick ||              ##
## grapple/launch/* || grapple/drag/* || grapple/cancel          ##
## Esecutore: il gancio | Macro: ID                              ##
## Unica fine dell'abilità: via gancio e corda, chi volava torna ##
## normale, parte la ricarica                                    ##
###################################################################

execute if entity @s[tag=grapple.hooked] run function arenaproject:skills/list/utility/grapple/end_victim with entity @s data
$execute as @a[scores={ap.ID=$(ID)}] run function arenaproject:skills/list/utility/grapple/end_caster
$execute as @e[tag=grapple.part,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/utility/grapple/remove
