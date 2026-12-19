#################################################################################
## Chiamata da animation/deaths/standard/start                                 ##
## Esecutore e posizione: il morto                                             ##
## La testa: un mannequin sdraiato (hitbox di 0.6 blocchi per lato) che il     ##
## gioco fa volare e rimbalzare da solo (attributo bounciness), con sopra due  ##
## item_display: la testa con la skin e quello che il morto portava in testa.  ##
## Il mannequin non si deve vedere: l'invisibilità non basta, gli spettatori   ##
## (quindi il morto) lo vedrebbero in trasparenza. Per questo ha come skin una ##
## texture vanilla tutta vuota.                                                ##
## item_display "fixed": il modello della testa è centrato sul suo perno.      ##
## Squadra del morto: niente spinte (collisionRule never).                     ##
## Punteggi del mannequin: ap.animation -> tick di vita rimasti,               ##
## ap.motion.* -> velocità (x1000) di prima (1) e di adesso (2)                ##
#################################################################################

summon mannequin ~ ~1.3 ~ {Tags:["death.part","death.actor","death.head","death.head_new"],data:{execution:"standard",spin:[0f,0f,0f,1f]},\
    profile:{texture:"minecraft:item/leather_chestplate_overlay"},hide_description:1b,pose:"swimming",Invulnerable:1b,Silent:1b,\
    active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b,show_icon:0b}],\
    attributes:[\
        {id:"minecraft:bounciness",base:0.75},\
        {id:"minecraft:air_drag_modifier",base:0.15},\
        {id:"minecraft:friction_modifier",base:0.12},\
        {id:"minecraft:step_height",base:0.0},\
        {id:"minecraft:knockback_resistance",base:1.0},\
        {id:"minecraft:explosion_knockback_resistance",base:1.0}\
    ],\
    Passengers:[\
        {id:"minecraft:item_display",Tags:["death.part","death.head_skin","death.head_item"],item_display:"fixed",interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.3f,0f],scale:[1.1f,1.1f,1.1f]}},\
        {id:"minecraft:item_display",Tags:["death.part","death.head_block","death.head_item"],item_display:"fixed",interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.3f,0f],scale:[1.25f,1.25f,1.25f]}}\
    ]}

# Vita: scoppia poco prima del nuovo round (40 tick di animazione + 100 di pausa)
scoreboard players set @e[type=mannequin,tag=death.head_new,limit=1] ap.animation 132

# Squadra, skin e decorazione del morto
execute if entity @s[team=ap.team1] run team join ap.team1 @e[type=mannequin,tag=death.head_new,limit=1]
execute if entity @s[team=ap.team2] run team join ap.team2 @e[type=mannequin,tag=death.head_new,limit=1]
loot replace entity @e[type=item_display,tag=death.head_skin,tag=death.head_item,limit=1] contents loot arenaproject:animation/player_head
item replace entity @e[type=item_display,tag=death.head_block,tag=death.head_item,limit=1] contents from entity @s armor.head
tag @e[type=item_display,tag=death.head_item] remove death.head_item

# Lancio
execute as @e[type=mannequin,tag=death.head_new,limit=1] at @s run function arenaproject:animation/deaths/standard/launch
