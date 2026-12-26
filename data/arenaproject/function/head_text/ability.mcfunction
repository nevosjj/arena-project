#######################################################################
## Chiamata da arenaproject:skills/activations/flow/marker ||        ##
## arenaproject:skills/auxiliary/charging/release ||                 ##
## portal/press || cactus_armor/press                                ##
## Esecutore e posizione: chi usa l'abilità                          ##
## Macro: type, name (abilityType e abilityName dell'abilità),       ##
## entry ("display" = attivazione, "display.recast" = riattivazione) ##
## Icona e nome dell'abilità sopra la testa, del colore del tipo.    ##
## Solo se in quella voce dei dati c'è headText:1                    ##
## (arenaproject:data/abilities/<tipo>). Lo vedono tutti, ma non     ##
## attraverso i muri. Dura 25 tick (arenaproject:head_text/tick)     ##
#######################################################################

$execute unless data storage arenaproject:ability_data/$(type) skills[{meta:{abilityName:"$(name)"}}].$(entry){headText:1} run return 0

# Testo: icona e nome in maiuscoletto (display.headName)
data modify storage arenaproject:game_memory head_text set value {text:{text:"",extra:[{text:""},{text:" "},{text:"",bold:true,color:"white"}]}}
$data modify storage arenaproject:game_memory head_text.text.extra[0] set from storage arenaproject:ability_data/$(type) skills[{meta:{abilityName:"$(name)"}}].display.icon
$data modify storage arenaproject:game_memory head_text.text.extra[2].text set from storage arenaproject:ability_data/$(type) skills[{meta:{abilityName:"$(name)"}}].display.headName

# Colore del tipo (gli stessi di arenaproject:data/selection_types, che in combattimento non è caricato)
$data modify storage arenaproject:game_memory head_text.type set value "$(type)"
execute if data storage arenaproject:game_memory head_text{type:"offensive"} run data modify storage arenaproject:game_memory head_text.text.extra[2].color set value "red"
execute if data storage arenaproject:game_memory head_text{type:"utility"} run data modify storage arenaproject:game_memory head_text.text.extra[2].color set value "yellow"
execute if data storage arenaproject:game_memory head_text{type:"support"} run data modify storage arenaproject:game_memory head_text.text.extra[2].color set value "green"
execute if data storage arenaproject:game_memory head_text{type:"ultimate"} run data modify storage arenaproject:game_memory head_text.text.extra[2].color set value "gold"

# Nasce piccolo: lo fa crescere head_text/tick
summon text_display ~ ~2.7 ~ {Tags:["head_text","head_text.new"],billboard:"center",alignment:"center",see_through:0b,shadow:1b,background:0,line_width:400,brightness:{sky:15,block:15},teleport_duration:23,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.01f,0.01f,0.01f]},text:""}
data modify entity @e[type=text_display,tag=head_text.new,limit=1] text set from storage arenaproject:game_memory head_text.text
scoreboard players set @e[type=text_display,tag=head_text.new] ap.temp 26
tag @e[type=text_display,tag=head_text.new] remove head_text.new
data remove storage arenaproject:game_memory head_text
