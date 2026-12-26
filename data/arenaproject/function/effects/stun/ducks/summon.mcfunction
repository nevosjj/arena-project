###############################################################
## Chiamata da arenaproject:effects/stun/ducks/start         ##
## Posizione: il giocatore stordito | Macro: ID, yaw (posto  ##
## nel cerchio). Una paperella: testa di giocatore girata di ##
## 90°, così guarda dove nuota. Skin: minecraft-heads.com/   ##
## custom-heads/head/99499-duck. summon.part: la tolgono     ##
## anche il nuovo round e la fine della partita              ##
###############################################################

$execute rotated $(yaw) 0 positioned ^ ^2 ^0.5 run summon item_display ~ ~ ~ {Tags:["summon.part","stun.duck"],Rotation:[$(yaw)f,0f],data:{ID:$(ID)},item_display:"fixed",teleport_duration:2,item:{id:"minecraft:player_head",count:1,components:{"minecraft:profile":{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTljN2JkNTgyNzJkODhhZWE1M2QwYjljM2M3NWQ4NzY3ZTAxYjIwYjlhODExMWRlNzVkZjlhYTlmMjcyYzk0MiJ9fX0="}]}}},transformation:{left_rotation:[0f,-0.70710677f,0f,0.70710677f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
