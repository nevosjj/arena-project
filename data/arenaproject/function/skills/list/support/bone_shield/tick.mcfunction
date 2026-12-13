# Feedback continuo dello scudo: ogni secondo (ap.duration.support multiplo di 20)
execute if predicate arenaproject:skills/bone_shield/second at @s run playsound entity.skeleton.step player @a ~ ~ ~ 2 1.5

scoreboard players remove @s ap.duration.support 1
execute if score @s ap.duration.support matches 0 at @s run function arenaproject:skills/list/support/bone_shield/marker_timer