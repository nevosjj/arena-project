##################################################################
## Chiamata da arenaproject:selection/dialog/confirm            ##
## || arenaproject:selection/insertion/select/random/pick_type  ##
## Macro: arenaproject:game_memory temporary                    ##
## (skill_type_str, skill_id, ID)                               ##
## Prende tutti i dati dell'abilità scelta                      ##
##################################################################

## Reset dei dati precedenti
$tag @s remove $(skill_type_str).condition.raycast
$tag @s remove $(skill_type_str).condition.area
$tag @s remove $(skill_type_str).destination_preview
$scoreboard players reset @s ap.condition.$(skill_type_str)
$scoreboard players reset @s ap.condition_range.$(skill_type_str)

## Estrazione dati skill nella temporanea
$data modify storage arenaproject:game_memory temporary.skill set from storage arenaproject:ability_data/$(skill_type_str) skills[$(skill_id)]

## Salva i dati dall'estrazione dati skill dalla temporanea
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(skill_type_str) set from storage arenaproject:game_memory temporary.skill

## Salva l'indice temporaneo dell'abilità
# Serve a cercare l'abilità giusta nell'array di ogni tipo abilità
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(skill_type_str).meta.dynamicIndex set from storage arenaproject:game_memory temporary.skill_id

# ap.counter.selection++ e rimozione tag (nel caso sia la prima volta che venga selezionata l'abilità nella partita casuale)
$scoreboard players add @s[tag=must_select.$(skill_type_str)] ap.counter.selection 1
$tag @s[tag=must_select.$(skill_type_str)] remove must_select.$(skill_type_str)

## COSTO ENERGIA (Esperienza)
# Esclusivo alle abilità offensive
execute if data storage arenaproject:game_memory temporary.skill.technical.cost \
store result score @s ap.experience_cost run data get storage arenaproject:game_memory temporary.skill.technical.cost

## RICARICA (Secondi)
# Esclusivo alle abilità Support, Utility, Ultimate
$execute store result score @s ap.cooldown.$(skill_type_str) run data get storage arenaproject:game_memory temporary.skill.technical.cooldown

## SALVATAGGIO STATISTICHE ABILITA DA DATAPATH A SCOREBOARD
# Range
$execute store result score @s ap.condition_range.$(skill_type_str) run data get storage arenaproject:game_memory temporary.skill.technical.range

## CONTROLLO CONDIZIONI
# Ha la condizione? Poni lo score ap.bool a 1
$execute if data storage arenaproject:game_memory temporary.skill.technical.condition run scoreboard players set @s ap.condition.$(skill_type_str) 1
# Che condizione ha? RAYCAST || AREA (tag)
$execute if data storage arenaproject:game_memory temporary.skill.technical.condition.raycast run tag @s add $(skill_type_str).condition.raycast
$execute if data storage arenaproject:game_memory temporary.skill.technical.condition.area run tag @s add $(skill_type_str).condition.area
# Range condizione (se manca resta technical.range, impostato sopra)
$execute if data storage arenaproject:game_memory temporary.skill.technical.condition.range store result score @s ap.condition_range.$(skill_type_str) run \
data get storage arenaproject:game_memory temporary.skill.technical.condition.range

## ANTEPRIMA DEL PUNTO D'ARRIVO (arenaproject:skills/auxiliary/destination_preview/check)
$execute if data storage arenaproject:game_memory temporary.skill.technical{destinationPreview:1b} run tag @s add $(skill_type_str).destination_preview

# Controllo selezione completa delle abilità
function arenaproject:selection/insertion/select/check_full

# Cleanup
data remove storage arenaproject:game_memory temporary