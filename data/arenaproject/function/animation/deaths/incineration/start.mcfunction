############################################################
## Chiamata da arenaproject:animation/deaths/general/play ##
## Esecutore e posizione: il morto                        ##
## Incenerimento: la testa cade a spirale lì vicino, si   ##
## conficca nel terreno, prende fuoco, brucia fino al     ##
## teschio wither e sprofonda negli inferi.               ##
## Attore: la testa, un mannequin come in standard/head   ##
## (skin vuota, sdraiato) con sopra testa e decorazione   ##
############################################################

# Il corpo va in cenere
particle smoke ~ ~0.9 ~ 0.25 0.45 0.25 0.02 25 force
particle white_ash ~ ~0.9 ~ 0.3 0.5 0.3 0 40 force
playsound entity.chicken.egg player @a ~ ~ ~ 1.5 0.6
playsound block.fire.extinguish player @a ~ ~ ~ 0.7 1.6

summon mannequin ~ ~1.3 ~ {Tags:["death.part","death.actor","death.inc_new"],data:{execution:"incineration",t:0,spin:[0f,0f,0f,1f]},\
    profile:{texture:"minecraft:item/leather_chestplate_overlay"},hide_description:1b,pose:"swimming",Invulnerable:1b,Silent:1b,\
    active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b,show_icon:0b}],\
    attributes:[\
        {id:"minecraft:bounciness",base:0.0},\
        {id:"minecraft:air_drag_modifier",base:0.15},\
        {id:"minecraft:step_height",base:0.0},\
        {id:"minecraft:knockback_resistance",base:1.0},\
        {id:"minecraft:explosion_knockback_resistance",base:1.0}\
    ],\
    Passengers:[\
        {id:"minecraft:item_display",Tags:["death.part","death.inc_skin","death.dress_skin"],item_display:"fixed",interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.3f,0f],scale:[1.1f,1.1f,1.1f]}},\
        {id:"minecraft:item_display",Tags:["death.part","death.inc_hat","death.dress_hat"],item_display:"fixed",interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.3f,0f],scale:[1.25f,1.25f,1.25f]}}\
    ]}

# Squadra del morto: niente spinte
execute if entity @s[team=ap.team1] run team join ap.team1 @e[type=mannequin,tag=death.inc_new,limit=1]
execute if entity @s[team=ap.team2] run team join ap.team2 @e[type=mannequin,tag=death.inc_new,limit=1]
function arenaproject:animation/deaths/general/dress

execute as @e[type=mannequin,tag=death.inc_new,limit=1] at @s run function arenaproject:animation/deaths/incineration/launch
