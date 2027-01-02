#######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/launch/crash ##
## Esecutore: il gancio | Macro: i suoi data (ID, stun)              ##
## Prima la fine, che mette il vetro della ricarica: lo              ##
## stordimento poi copre gli oggetti con le uova                     ##
#######################################################################

execute as @a[tag=grapple.crashed] run function arenaproject:skills/list/utility/grapple/launch/halt
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

execute at @a[tag=grapple.crashed] run playsound block.anvil.land player @a ~ ~ ~ 1 0.7
execute at @a[tag=grapple.crashed] run playsound entity.player.attack.knockback player @a ~ ~ ~ 2 0.6
execute at @a[tag=grapple.crashed] run particle crit ~ ~1 ~ 0.3 0.4 0.3 0.3 20 force
$execute as @a[tag=grapple.crashed] run function arenaproject:effects/stun/apply {duration:$(stun)}
