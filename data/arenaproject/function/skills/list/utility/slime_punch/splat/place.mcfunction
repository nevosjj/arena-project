#####################################################################
## Chiamata da slime_punch/splat/face                              ##
## Posizione: davanti al muro | Macro: yaw (verso il muro)         ##
## Schizzo: una macchia grande e quattro piccole, blocchi di slime ##
## schiacciati. Nascono a 0 e si aprono in splat/tick. Forme nei   ##
## data: full (aperta), sag (colata), none (sparita)               ##
#####################################################################

$summon block_display ~ ~ ~ {Tags:["slime_punch.splat"],block_state:"minecraft:slime_block",Rotation:[$(yaw)f,0.0f],\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.000f,0.000f,0.05f],scale:[0.0f,0.0f,0.0f]},\
    data:{full:{translation:[-0.550f,-0.475f,-0.090f],scale:[1.100f,0.950f,0.140f]},\
    sag:{translation:[-0.550f,-0.575f,-0.090f],scale:[1.100f,1.030f,0.140f]},\
    none:{translation:[0.000f,-0.100f,0.05f],scale:[0.0f,0.0f,0.0f]}}}
$summon block_display ~ ~ ~ {Tags:["slime_punch.splat"],block_state:"minecraft:slime_block",Rotation:[$(yaw)f,0.0f],\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.720f,0.380f,0.05f],scale:[0.0f,0.0f,0.0f]},\
    data:{full:{translation:[-0.910f,0.210f,-0.050f],scale:[0.380f,0.340f,0.100f]},\
    sag:{translation:[-0.910f,0.160f,-0.050f],scale:[0.380f,0.380f,0.100f]},\
    none:{translation:[-0.720f,0.330f,0.05f],scale:[0.0f,0.0f,0.0f]}}}
$summon block_display ~ ~ ~ {Tags:["slime_punch.splat"],block_state:"minecraft:slime_block",Rotation:[$(yaw)f,0.0f],\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.660f,0.520f,0.05f],scale:[0.0f,0.0f,0.0f]},\
    data:{full:{translation:[0.520f,0.380f,-0.040f],scale:[0.280f,0.280f,0.090f]},\
    sag:{translation:[0.520f,0.340f,-0.040f],scale:[0.280f,0.312f,0.090f]},\
    none:{translation:[0.660f,0.480f,0.05f],scale:[0.0f,0.0f,0.0f]}}}
$summon block_display ~ ~ ~ {Tags:["slime_punch.splat"],block_state:"minecraft:slime_block",Rotation:[$(yaw)f,0.0f],\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.620f,-0.420f,0.05f],scale:[0.0f,0.0f,0.0f]},\
    data:{full:{translation:[0.410f,-0.600f,-0.060f],scale:[0.420f,0.360f,0.110f]},\
    sag:{translation:[0.410f,-0.720f,-0.060f],scale:[0.420f,0.456f,0.110f]},\
    none:{translation:[0.620f,-0.540f,0.05f],scale:[0.0f,0.0f,0.0f]}}}
$summon block_display ~ ~ ~ {Tags:["slime_punch.splat"],block_state:"minecraft:slime_block",Rotation:[$(yaw)f,0.0f],\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.360f,-0.580f,0.05f],scale:[0.0f,0.0f,0.0f]},\
    data:{full:{translation:[-0.460f,-0.790f,-0.070f],scale:[0.200f,0.420f,0.120f]},\
    sag:{translation:[-0.460f,-1.070f,-0.070f],scale:[0.200f,0.644f,0.120f]},\
    none:{translation:[-0.360f,-0.860f,0.05f],scale:[0.0f,0.0f,0.0f]}}}

particle block{block_state:"minecraft:slime_block"} ~ ~ ~ 0.35 0.35 0.35 0.15 40 force
particle item_slime ~ ~ ~ 0.4 0.4 0.4 0 40 force
particle cloud ~ ~ ~ 0.25 0.25 0.25 0.08 12 force
return 1
