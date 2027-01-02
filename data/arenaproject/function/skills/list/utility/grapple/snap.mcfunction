####################################################################
## Chiamata da grapple/hook/{tick,wait,fly} || grapple/drag/start ##
## Esecutore e posizione: il gancio | Macro: i suoi data (ID)     ##
## Corda spezzata: a vuoto, troppo lontano, tempo scaduto, caster ##
## stordito, nemico perso o guardia di Disarmo                    ##
####################################################################

playsound item.lead.break player @a ~ ~ ~ 2 0.8
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound item.lead.break player @a ~ ~ ~ 1.5 0.8
particle block{block_state:"minecraft:anvil"} ~ ~ ~ 0.2 0.2 0.2 0 12 force
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
