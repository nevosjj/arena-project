##########################################################
## Chiamata da arenaproject:health/auxiliary/actionbar  ##
## Esecutore: un giocatore con ap.pref.bar_effects = 1  ##
## Effetti attivi in fondo all'actionbar: icona +       ##
## secondi rimasti (score in tick). Nuovo effetto = una ##
## riga qui. La rigenerazione non c'è: si vede già tra  ##
## parentesi (vita rigenerativa rimasta). Zanne         ##
## cremisi e abilità a carica: icona dell'abilità e     ##
## cariche, non secondi (actionbar_charges)             ##
##########################################################

data modify storage arenaproject:game_memory bar.effects set value {text:"",extra:[]}

# Effetti negativi
execute if score @s ap.effect.stunned matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.stunned",atlas:"particles",sprite:"angry",color:"#c47777"}
execute if score @s ap.effect.disarmed matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.disarmed",atlas:"items",sprite:"item/iron_sword",color:"#c47777"}
execute if score @s ap.effect.immobilized matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.immobilized",atlas:"gui",sprite:"mob_effect/weaving",color:"#c47777"}
execute if score @s ap.effect.poisoned matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.poisoned",atlas:"gui",sprite:"mob_effect/poison",color:"#c47777"}
execute if score @s ap.freeze_breath.counter matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.freeze_breath.counter",atlas:"gui",sprite:"mob_effect/slowness",color:"#c47777"}
execute if score @s ap.burning_breath.time matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.burning_breath.time",atlas:"items",sprite:"item/blaze_powder",color:"#c47777"}
execute if score @s ap.effect.slowed matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.slowed",atlas:"gui",sprite:"mob_effect/slowness",color:"#c47777"}
execute if score @s ap.effect.weakened matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.weakened",atlas:"gui",sprite:"mob_effect/weakness",color:"#c47777"}

# Effetti positivi
execute if score @s ap.effect.barrier matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.effect.barrier",atlas:"gui",sprite:"mob_effect/absorption",color:"#b5e8a0"}
execute if score @s ap.powerup.berserk_timer matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.powerup.berserk_timer",atlas:"gui",sprite:"mob_effect/strength",color:"#b5e8a0"}
execute if score @s ap.powerup.ice_timer matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.powerup.ice_timer",atlas:"items",sprite:"item/snowball",color:"#b5e8a0"}
execute if score @s ap.end_teleport.counter matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.end_teleport.counter",atlas:"gui",sprite:"mob_effect/speed",color:"#b5e8a0"}

execute if score @s ap.power_song.time matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.power_song.time",atlas:"items",sprite:"item/music_disc_otherside",color:"#b5e8a0"}

execute if score @s ap.grapple.boost matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.grapple.boost",atlas:"gui",sprite:"mob_effect/speed",color:"#b5e8a0"}

# Abilità attive (Armatura cactus: icona, secondi, danni accumulati)
execute if entity @s[tag=portal.active] run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.duration.support",atlas:"items",sprite:"item/clock_00",color:"#b5e8a0"}
execute if entity @s[tag=slime_punch.active] run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.duration.utility",atlas:"items",sprite:"item/slime_ball",color:"#b5e8a0"}
execute if entity @s[tag=disarm.guard] run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.duration.utility",atlas:"gui",sprite:"mob_effect/resistance",color:"#b5e8a0"}
execute if entity @s[tag=grapple.active] if score @s ap.duration.utility matches 1.. run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.duration.utility",atlas:"items",sprite:"item/lead",color:"#b5e8a0"}
execute if entity @s[tag=cactus_armor.active] run function arenaproject:health/auxiliary/actionbar_effect {objective:"ap.cactus.time",atlas:"blocks",sprite:"block/cactus_side",color:"#b5e8a0"}
execute if entity @s[tag=cactus_armor.active] run data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{score:{name:"@s",objective:"ap.cactus.spines"},color:"#7ec850",shadow_color:-11184811},{text:" "}]}

# Cariche
execute if entity @s[tag=crimson_fangs.active] run function arenaproject:health/auxiliary/actionbar_charges {type:"offensive",objective:"ap.counter.offensive",color:"#dc143c"}
execute if score @s ap.charging.amount matches 1.. run function arenaproject:health/auxiliary/actionbar_charging

execute if data storage arenaproject:game_memory bar.effects.extra[0] if data storage arenaproject:game_memory bar.parts[1] run data modify storage arenaproject:game_memory bar.parts append value {text:"|| ",color:"dark_gray",bold:true}
execute if data storage arenaproject:game_memory bar.effects.extra[0] run data modify storage arenaproject:game_memory bar.parts append from storage arenaproject:game_memory bar.effects
data remove storage arenaproject:game_memory bar.effects
