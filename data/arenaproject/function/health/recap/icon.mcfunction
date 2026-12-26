######################################################################
## Chiamata da arenaproject:health/recap/rows ||                    ##
## arenaproject:recording/recap/sort                                ##
## Macro: arenaproject:recap pick (what)                            ##
## Icona e colore della fonte: quelli dell'abilità con quel nome, o ##
## dell'effetto. La spada è già il default                          ##
######################################################################

$execute if data storage arenaproject:ability_data/offensive skills[{display:{name:"$(what)"}}] run data modify storage arenaproject:recap pick.color set value "red"
$data modify storage arenaproject:recap pick.icon set from storage arenaproject:ability_data/offensive skills[{display:{name:"$(what)"}}].display.icon
$execute if data storage arenaproject:ability_data/utility skills[{display:{name:"$(what)"}}] run data modify storage arenaproject:recap pick.color set value "yellow"
$data modify storage arenaproject:recap pick.icon set from storage arenaproject:ability_data/utility skills[{display:{name:"$(what)"}}].display.icon
$execute if data storage arenaproject:ability_data/support skills[{display:{name:"$(what)"}}] run data modify storage arenaproject:recap pick.color set value "green"
$data modify storage arenaproject:recap pick.icon set from storage arenaproject:ability_data/support skills[{display:{name:"$(what)"}}].display.icon
$execute if data storage arenaproject:ability_data/ultimate skills[{display:{name:"$(what)"}}] run data modify storage arenaproject:recap pick.color set value "gold"
$data modify storage arenaproject:recap pick.icon set from storage arenaproject:ability_data/ultimate skills[{display:{name:"$(what)"}}].display.icon

execute if data storage arenaproject:recap pick{what:"Veleno"} run data modify storage arenaproject:recap pick.icon set value {type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/poison"}
execute if data storage arenaproject:recap pick{what:"Pozione del Ringiovanimento"} run data modify storage arenaproject:recap pick merge value {color:"green",icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/regeneration"}}
execute if data storage arenaproject:recap pick{what:"Danno Anello"} run data modify storage arenaproject:recap pick.icon set value {type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/wither"}
