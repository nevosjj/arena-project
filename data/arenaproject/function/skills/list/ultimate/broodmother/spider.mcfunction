########################################################################
## Chiamata da broodmother/setup_mother e broodmother/setup_child     ##
## Esecutore e posizione: l'evocazione                                ##
## Macro: i suoi data (mob, spawnScale, teamID, jumpMotion)           ##
## Ragno con l'AI accesa (così Motion lo muove) ma bloccata:          ##
## movement_speed, jump_strength 0 -> non cammina e non salta da solo ##
## follow_range 0.01               -> non insegue (0 = illimitato!)   ##
## home_radius 0                   -> non passeggia                   ##
## air_drag, friction 0            -> volo a parabola, senza attrito  ##
## Team del caster: niente spinte (collisionRule never).              ##
## mob = spider (madre) o cave_spider (figli).                        ##
## La madre nasce piccola (spawnScale), quella vera (scale) arriva    ##
## col primo salto.                                                   ##
## data = squadra e velocità di rimbalzo per il Tornado.              ##
## Tag summon.part (cleanup) e summon.mob (sparisce senza             ##
## animazione di morte). Chi chiama toglie broodmother.this           ##
########################################################################

$summon $(mob) ~ ~ ~ {Silent:1b,Invulnerable:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",Team:"ap.team$(teamID)",home_radius:0,home_pos:[I;0,0,0],data:{teamID:$(teamID),motion:$(jumpMotion)},\
    attributes:[\
        {id:"minecraft:scale",base:$(spawnScale)},\
        {id:"minecraft:movement_speed",base:0.0},\
        {id:"minecraft:jump_strength",base:0.0},\
        {id:"minecraft:follow_range",base:0.01},\
        {id:"minecraft:attack_damage",base:0.0},\
        {id:"minecraft:knockback_resistance",base:1.0},\
        {id:"minecraft:explosion_knockback_resistance",base:1.0},\
        {id:"minecraft:air_drag_modifier",base:0.0},\
        {id:"minecraft:friction_modifier",base:0.0}\
    ],\
    Tags:["summon.part","summon.mob","broodmother.spider","broodmother.this"]}
scoreboard players operation @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,distance=..0.1,limit=1] ap.summon.link = @s ap.summon.link
