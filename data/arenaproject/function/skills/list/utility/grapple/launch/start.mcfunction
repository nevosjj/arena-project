#############################################################
## Chiamata da arenaproject:skills/list/utility/grapple/go ##
## Esecutore: il gancio piantato | Macro: i suoi data (ID) ##
## Il caster vola sul punto d'arrivo (grapple.dock)        ##
#############################################################

# Da dove parte: serve per la distanza percorsa (launch/land)
$data modify entity @s data.start set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos

$function arenaproject:skills/list/utility/grapple/launch/measure {ID:$(ID),player:$(ID)}
# Sul pavimento mira 0.3 sotto: tocca terra sul gancio e non un tick dopo
execute if entity @s[tag=!grapple.wall,tag=!grapple.ceiling] run data modify storage arenaproject:game_memory grapple_flight.drop set value 0.3f
function arenaproject:skills/list/utility/grapple/launch/vector
# Direzione, per il saltino contro i muri (launch/land)
data modify entity @s data.v set from storage arenaproject:game_memory impulse

$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/launch/player
