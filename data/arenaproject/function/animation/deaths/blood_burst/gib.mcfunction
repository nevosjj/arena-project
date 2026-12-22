##########################################################
## Chiamata da animation/deaths/blood_burst/burst       ##
## Posizione: la testa | Macro: item, scale             ##
## Un pezzo: mannequin piccolo e invisibile (scala 0.5, ##
## skin vuota come standard/head) che vola da solo, con ##
## sopra l'oggetto. Spinta a caso in ogni direzione,    ##
## verso l'alto. Attore: blood_burst/gib/tick           ##
##########################################################

$summon mannequin ~ ~-0.15 ~ {Tags:["death.part","death.actor","death.bb_gib_new"],data:{execution:"blood_burst/gib",t:0,spin:[0f,0f,0f,1f]},\
    profile:{texture:"minecraft:item/leather_chestplate_overlay"},hide_description:1b,pose:"swimming",Invulnerable:1b,Silent:1b,\
    active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b,show_icon:0b}],\
    attributes:[\
        {id:"minecraft:scale",base:0.5},\
        {id:"minecraft:bounciness",base:0.3},\
        {id:"minecraft:air_drag_modifier",base:0.3},\
        {id:"minecraft:friction_modifier",base:0.3},\
        {id:"minecraft:step_height",base:0.0},\
        {id:"minecraft:knockback_resistance",base:1.0},\
        {id:"minecraft:explosion_knockback_resistance",base:1.0}\
    ],\
    Passengers:[\
        {id:"minecraft:item_display",Tags:["death.part","death.bb_gib_item"],item:{id:"$(item)",count:1},item_display:"fixed",interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.15f,0f],scale:[$(scale)f,$(scale)f,$(scale)f]}}\
    ]}
execute as @e[type=mannequin,tag=death.bb_gib_new] run function arenaproject:animation/deaths/blood_burst/gib/launch
