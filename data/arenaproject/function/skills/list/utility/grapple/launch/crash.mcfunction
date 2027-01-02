###################################################################
## Chiamata da grapple/launch/tick || grapple/drag/tick          ##
## Esecutore: chi ha sbattuto (caster o nemico agganciato)       ##
## Muro in anticipo: il volo finisce e resta stordito. Il gancio ##
## si ritrova dal tag grapple.crash_hook, messo qui              ##
###################################################################

tag @s add grapple.crashed
execute as @e[type=marker,tag=grapple.hook,tag=grapple.pulling] run function arenaproject:skills/list/utility/grapple/launch/crash_find with entity @s data
execute as @e[type=marker,tag=grapple.crash_hook,limit=1] run function arenaproject:skills/list/utility/grapple/launch/crash_end with entity @s data
tag @e[type=marker,tag=grapple.crash_hook] remove grapple.crash_hook
tag @s remove grapple.crashed
