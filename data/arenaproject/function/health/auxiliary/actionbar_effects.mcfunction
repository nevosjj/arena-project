##########################################################
## Chiamata da arenaproject:health/auxiliary/actionbar  ##
## Esecutore: un giocatore con ap.pref.bar_effects = 1  ##
## Effetti attivi in fondo all'actionbar: icona +       ##
## secondi rimasti (score in tick). Nuovo effetto = una ##
## riga qui. La rigenerazione non c'è: si vede già tra  ##
## parentesi (vita rigenerativa rimasta). Zanne         ##
## cremisi e abilità a carica: cariche, non secondi     ##
##########################################################

data modify storage arenaproject:game_memory bar.effects set value {text:"",extra:[]}
execute if score @s ap.effect.stunned matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.stunned",sprite:"nausea",color:"#c47777"}
execute if score @s ap.effect.immobilized matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.immobilized",sprite:"weaving",color:"#c47777"}
execute if score @s ap.effect.poisoned matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.poisoned",sprite:"poison",color:"#c47777"}
execute if score @s ap.freeze_breath.counter matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.freeze_breath.counter",sprite:"slowness",color:"#c47777"}
execute if score @s ap.phoenix_egg.weakness matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.phoenix_egg.weakness",sprite:"weakness",color:"#c47777"}
execute if score @s ap.effect.barrier matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.barrier",sprite:"absorption",color:"#b5e8a0"}
execute if score @s ap.powerup.berserk_timer matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.powerup.berserk_timer",sprite:"strength",color:"#b5e8a0"}
execute if score @s ap.end_teleport.counter matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.end_teleport.counter",sprite:"speed",color:"#b5e8a0"}
execute if entity @s[tag=portal.active] run function arenaproject:health/auxiliary/actionbar_item {objective:"ap.duration.support",sprite:"clock_00",color:"#b5e8a0"}
execute if entity @s[tag=slime_punch.active] run function arenaproject:health/auxiliary/actionbar_item {objective:"ap.duration.utility",sprite:"slime_ball",color:"#b5e8a0"}
execute if entity @s[tag=cactus_shield.active] run function arenaproject:health/auxiliary/actionbar_item {objective:"ap.cactus.time",sprite:"clock_00",color:"#b5e8a0"}
execute if entity @s[tag=cactus_shield.active] run data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/cactus_side"},{text:" "},{score:{name:"@s",objective:"ap.cactus.spines"},color:"#7ec850",shadow_color:-11184811},{text:" "}]}
execute if entity @s[tag=crimson_fangs.active] run data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/crimson_roots"},{text:" "},{score:{name:"@s",objective:"ap.counter.offensive"},color:"#dc143c",shadow_color:-11184811},{text:"x ",color:"#dc143c",shadow_color:-11184811}]}
execute if score @s ap.charging.amount matches 1.. run data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/experience_bottle"},{text:" "},{score:{name:"@s",objective:"ap.charging.amount"},color:"#b5e8a0",shadow_color:-11184811},{text:"x ",color:"#b5e8a0",shadow_color:-11184811}]}
execute if data storage arenaproject:game_memory bar.effects.extra[0] if data storage arenaproject:game_memory bar.parts[1] run data modify storage arenaproject:game_memory bar.parts append value {text:"|| ",color:"dark_gray",bold:true}
execute if data storage arenaproject:game_memory bar.effects.extra[0] run data modify storage arenaproject:game_memory bar.parts append from storage arenaproject:game_memory bar.effects
data remove storage arenaproject:game_memory bar.effects
