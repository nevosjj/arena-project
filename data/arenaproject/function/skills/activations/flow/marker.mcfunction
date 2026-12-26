############################################################################################################
## Chiamata da arenaproject:skills/activations/flow/macro_call                                            ##
## Macro: meta dell'abilità (abilityName, abilityType)                                                    ##
## Evoca il marker dell'abilità, gli inietta i dati e chiama arenaproject:skills/list/<tipo>/<nome>/init. ##
############################################################################################################

# Evoca marker che contiene le informazioni
$summon marker ~ ~1 ~ {Tags:["new_marker","$(abilityName).marker"]}

# Fai partire la funzione dai dati del giocatore giusto
execute as @e[type=marker,tag=new_marker,distance=..2,limit=1,sort=nearest] run function arenaproject:skills/activations/flow/assign_data with storage arenaproject:game_memory temporary.activation

# Ricerca funzione dalla macro temporanea
$function arenaproject:skills/list/$(abilityType)/$(abilityName)/init

# Nome sopra la testa, dove il giocatore è adesso (Teletrasporto dell'End: all'arrivo)
# Abilità a carica: al rilascio, in arenaproject:skills/auxiliary/charging/release
$execute unless data storage arenaproject:ability_data/$(abilityType) skills[{meta:{abilityName:"$(abilityName)"}}].technical.chargeTicks at @s run function arenaproject:head_text/ability {type:"$(abilityType)",name:"$(abilityName)",entry:"display"}

# Cleanup
data remove storage arenaproject:game_memory temporary
