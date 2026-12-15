########################################################################
## Chiamata da arenaproject:tick/1second, arenaproject:health/math/*, ##
## arenaproject:health/regeneration/heal, auxiliary/attack_hurt,      ##
## recent_damage, arenaproject:admin/main/heal_all,                   ##
## arenaproject:match/overtime/poison                                ##
## Esecutore: un giocatore della partita                              ##
## Actionbar: vita, (barriera), (danni recenti),                      ##
## (rigenerazione), (colpi combo), poi le ricariche.                  ##
## La barriera si vede solo quando c'è, le altre quattro              ##
## parti seguono le impostazioni del giocatore                        ##
## (ap.pref.*). Si monta in game_memory bar.parts                     ##
########################################################################

# Durante la pausa tra i round l'actionbar mostra il vincitore (arenaproject:match/round/pause)
execute if stopwatch arenaproject:match/round_break 0.. run return fail

data modify storage arenaproject:game_memory bar.parts set value [{text:""}]

# Vita
execute if score @s ap.pref.bar_health matches 1 run data modify storage arenaproject:game_memory bar.parts append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:particles",sprite:"heart"},{text:" "},{score:{name:"@s",objective:"ap.stat.current_health"},color:"dark_green",shadow_color:-11184811},{text:" "}]}

# Barriera
execute if score @s ap.stat.barrier matches 1.. run data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"dark_gray",extra:[{text:"("},{score:{name:"@s",objective:"ap.stat.barrier"},color:"#ffee99",shadow_color:-11184811},{text:") "}]}

# Danni recenti
execute if score @s ap.pref.bar_recent matches 1 run data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"dark_gray",extra:[{text:"("},{score:{name:"@s",objective:"ap.recent_damage"},color:"#c47777",shadow_color:-11184811},{text:") "}]}

# Vita rigenerativa rimasta (pool vuota = score assente: 0 scritto a mano)
execute if score @s ap.pref.bar_regen matches 1 if score @s ap.stat.regeneration_pool matches 1.. run data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"dark_gray",extra:[{text:"("},{score:{name:"@s",objective:"ap.stat.regeneration_pool"},color:"#f7b6d2",shadow_color:-11184811},{text:") "}]}
execute if score @s ap.pref.bar_regen matches 1 unless score @s ap.stat.regeneration_pool matches 1.. run data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"dark_gray",extra:[{text:"("},{text:"0",color:"#f7b6d2",shadow_color:-11184811},{text:") "}]}

# Colpi verso il bonus XP della combo
execute if score @s ap.pref.bar_combo matches 1 run data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"dark_gray",extra:[{text:"("},{score:{name:"@s",objective:"ap.experience_combo"},color:"#b5e8a0",shadow_color:-11184811},{text:"/"},{score:{name:"@s",objective:"ap.experience_combo_hits"},color:"#b5e8a0",shadow_color:-11184811},{text:") "}]}

# Separatore, solo se prima c'è qualcosa
execute if data storage arenaproject:game_memory bar.parts[1] run data modify storage arenaproject:game_memory bar.parts append value {text:"|| ",color:"dark_gray",bold:true}

# Ricariche
data modify storage arenaproject:game_memory bar.parts append value {text:"",color:"gray",extra:[\
    {text:"CTRL ",color:"yellow",bold:true},{score:{name:"@s",objective:"ap.cooldown.utility_timer"},shadow_color:-11184811},{text:" "},\
    {text:"SUPP ",color:"green",bold:true},{score:{name:"@s",objective:"ap.cooldown.support_timer"},shadow_color:-11184811},{text:" "},\
    {text:"ULT ",color:"gold",bold:true},{score:{name:"@s",objective:"ap.cooldown.ultimate_timer"},shadow_color:-11184811}]}

function arenaproject:health/auxiliary/actionbar_show with storage arenaproject:game_memory bar
data remove storage arenaproject:game_memory bar
