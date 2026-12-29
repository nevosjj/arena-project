############################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/consume     ##
## Esecutore e posizione: la stella (testa) che si rompe                  ##
## Macro: i suoi data (ID, i)                                             ##
## Il guscio va in frantumi e si spengono le due linee che arrivano a lei ##
############################################################################

particle block{block_state:"minecraft:light_blue_stained_glass"} ^ ^ ^1.06 0.1 0.1 0.1 0 8 force
particle firework ^ ^ ^1.06 0 0 0 0.08 6 force
particle dust{color:[1.0,0.9,0.35],scale:0.8} ^ ^ ^1.06 0.12 0.12 0.12 0 6 force

$execute as @e[type=item_display,tag=stellar_favor.shell,scores={ap.ID=$(ID)},nbt={data:{i:$(i)}}] run function arenaproject:skills/list/support/stellar_favor/star/remove
$execute as @e[type=block_display,tag=stellar_favor.line,scores={ap.ID=$(ID)},nbt={data:{a:$(i)}}] run function arenaproject:skills/list/support/stellar_favor/star/remove
$execute as @e[type=block_display,tag=stellar_favor.line,scores={ap.ID=$(ID)},nbt={data:{b:$(i)}}] run function arenaproject:skills/list/support/stellar_favor/star/remove
function arenaproject:skills/list/support/stellar_favor/star/remove
