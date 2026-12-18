#####################################################################
## Chiamata da slime_punch/flight/impact_wall || impact_player     ##
## Esecutore: il marker | Posizione: la vittima                    ##
## Danno con il flusso delle abilità (targeting/apply_damage) alla ##
## vittima e a chi ha colpito (slime_punch.struck), stordimento in ##
## slime_punch/damage_consequence. Il marker aspetta la fine del   ##
## rimbalzo (flight/step)                                          ##
#####################################################################

tag @s add slime_punch.impacted
scoreboard players set @s ap.temp 0

playsound entity.slime.death player @a ~ ~ ~ 2 0.6
playsound block.slime_block.break player @a ~ ~ ~ 2 0.7

function arenaproject:skills/auxiliary/targeting/source
tag @a[tag=slime_punch.target] add target.selected
tag @a[tag=slime_punch.struck] add target.selected
execute as @a[tag=target.selected] run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource
function arenaproject:skills/auxiliary/targeting/clear
tag @a[tag=slime_punch.struck] remove slime_punch.struck
