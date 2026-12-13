# Reset
tag @s remove utility_down
scoreboard players reset @s ap.cooldown.utility_timer

# Melodia, se l'avviso è attivo (arenaproject:melody/tick)
execute if score @s ap.pref.util_ready matches 1 run scoreboard players set @s ap.melody.util 0

# Inizializzazione ristorso oggetto e dati temporanei
data modify storage arenaproject:game_memory temporary.restore merge value {itemIndex:"1",itemDye:"minecraft:yellow_dye",itemNameColor:"yellow",skillTYPE_txt:"utility"}

# Estrai informazioni abilità
function arenaproject:skills/restore/macro_call

# Cleanup
data remove storage arenaproject:game_memory temporary