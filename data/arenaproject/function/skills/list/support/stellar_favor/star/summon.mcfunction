#################################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/star/ring        ##
## Esecutore e posizione: il caster | Macro: ID, i (numero della stella),      ##
## yaw (la sua direzione)                                                      ##
## Due display sul centro del caster, spostati in fuori dalla transformation:  ##
## - testa: la stella, a 1,06 blocchi                                          ##
## - guscio: cubo di vetro col luccichio, che le gira intorno. Scala NEGATIVA: ##
## il cubo è rovesciato e si vedono solo le pareti di fondo. Dritto, il        ##
## luccichio lo renderebbe quasi opaco e coprirebbe la testa                   ##
## Nascono minuscoli; data.open è la forma da aperti (star/open), data.spin i  ##
## quarti di giro del guscio (star/spin)                                       ##
#################################################################################

$summon item_display ~ ~0.9 ~ {Tags:["stellar_favor.part","stellar_favor.star","stellar_favor.seed","stellar_favor.new"],Rotation:[$(yaw)f,0f],item_display:"fixed",teleport_duration:1,brightness:{sky:15,block:15},\
    item:{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTdjNjZmNWE0YjQwODAwNWIzMzZkYTY2NzZlOGY2YTJhNjdlZWEzMTVmYjdlOTEzNjBhY2MwNDc4MDJmYTMyMCJ9fX0="}]}}},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.01f,0.01f,0.01f]},\
    data:{ID:$(ID),i:$(i),open:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,1.06f],scale:[0.36f,0.36f,0.36f]}}}
$summon item_display ~ ~0.9 ~ {Tags:["stellar_favor.part","stellar_favor.shell","stellar_favor.seed","stellar_favor.new"],Rotation:[$(yaw)f,0f],item_display:"fixed",teleport_duration:1,brightness:{sky:15,block:15},\
    item:{id:"minecraft:light_blue_stained_glass",count:1,components:{"minecraft:enchantment_glint_override":true}},\
    transformation:{left_rotation:[0.3007f,0f,0f,0.9537f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[-0.01f,-0.01f,-0.01f]},\
    data:{ID:$(ID),i:$(i),open:{left_rotation:[0.3007f,0f,0f,0.9537f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,1.06f],scale:[-0.76f,-0.76f,-0.76f]},\
        spin:[[0f,-0.7071f,0f,0.7071f],[0f,-1f,0f,0f],[0f,-0.7071f,0f,-0.7071f],[0f,0f,0f,1f]]}}
$scoreboard players set @e[tag=stellar_favor.new] ap.ID $(ID)
tag @e[tag=stellar_favor.new] remove stellar_favor.new
