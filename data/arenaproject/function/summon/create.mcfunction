###########################################################################################################
## Chiamata dalle abilità con evocazioni (es. arenaproject:skills/list/support/regen_dispenser/init)     ##
## Uso: function arenaproject:summon/create with entity @s data                                          ##
## Esecutore: il marker dell'abilità (data: abilityName, abilityType, ID, teamID, width, height, health) ##
## Data opzionale: healthType:"hits" -> vita a colpi (tag "summon.hits"), senza il campo vita in HP.     ##
## Posizione: i piedi della hitbox                                                                       ##
## Crea l'evocazione: una interaction "player_summon" autonoma, con i data dell'abilità.                 ##
## Resta col tag "summon.new": il setup dell'abilità la prende in carico e lo toglie.                    ##
###########################################################################################################

# Hitbox
$summon interaction ~ ~ ~ {width:$(width)f,height:$(height)f,response:1b,Tags:["player_summon","summon.part","summon.new"]}

# Dati dell'abilità
data modify entity @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] data set from entity @s data

# Statistiche
$scoreboard players set @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] ap.summon.health $(health)
execute if data entity @s data{healthType:"hits"} run tag @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] add summon.hits
scoreboard players set @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] ap.summon.iframes 0
scoreboard players operation @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] ap.ID = @s ap.ID
scoreboard players operation @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] ap.teamID = @s ap.teamID

# Difesa dai danni abilità, in percentuale (data opzionale abilityDefense; solo con la vita in HP)
execute if data entity @s data.abilityDefense store result score @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] ap.stat.ability_defense run data get entity @s data.abilityDefense

# Indicatore HP: text_display piccolo, passeggero della hitbox (resta sopra anche se si muove o cambia dimensione)
summon text_display ~ ~ ~ {Tags:["summon.part","summon.health_display","summon.health_new"],billboard:"center",shadow:1b,background:0,see_through:0b,alignment:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.15f,0f],scale:[0.5f,0.5f,0.5f]},text:""}
ride @e[type=text_display,tag=summon.health_new,distance=..0.1,limit=1] mount @e[type=interaction,tag=summon.new,distance=..0.1,limit=1]
tag @e[type=text_display,tag=summon.health_new] remove summon.health_new
execute as @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] run function arenaproject:summon/health_display
