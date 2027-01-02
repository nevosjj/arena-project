####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/drag/tick ##
## Esecutore: il gancio | Macro: i suoi data (ID, victim, stun)   ##
## Scontro: si fermano tutti e due e restano storditi. La guardia ##
## di Disarmo del nemico para il suo Stordimento, non quello del  ##
## caster. Una stella di Favore Stellare lo annulla (stun/apply)  ##
####################################################################

$tag @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] add grapple.clash
$tag @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] add grapple.clash
execute as @a[tag=grapple.clash] run function arenaproject:skills/list/utility/grapple/launch/halt
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

execute at @a[tag=grapple.clash] run particle crit ~ ~1 ~ 0.3 0.4 0.3 0.4 20 force
execute at @a[tag=grapple.clash,limit=1] run particle explosion ~ ~1 ~ 0 0 0 0 1 force
execute at @a[tag=grapple.clash,limit=1] run playsound block.anvil.land player @a ~ ~ ~ 1.5 0.6
execute at @a[tag=grapple.clash,limit=1] run playsound entity.player.attack.knockback player @a ~ ~ ~ 2 0.5
execute at @a[tag=grapple.clash,limit=1] run playsound item.mace.smash_ground player @a ~ ~ ~ 1.2 1.2
$tag @a[tag=grapple.clash,tag=disarm.guard,scores={ap.ID=$(victim)}] remove grapple.clash
$execute as @a[tag=grapple.clash] run function arenaproject:effects/stun/apply {duration:$(stun)}
tag @a[tag=grapple.clash] remove grapple.clash
