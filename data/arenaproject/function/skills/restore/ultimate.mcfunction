# Reset
tag @s remove ultimate_down
scoreboard players reset @s ap.cooldown.ultimate_timer

# Melodia, se l'avviso è attivo (arenaproject:melody/tick)
execute if score @s ap.pref.ult_ready matches 1 run scoreboard players set @s ap.melody.ult 0

# Inizializzazione ristorso oggetto e dati temporanei
data modify storage arenaproject:game_memory temporary.restore merge value {itemIndex:"3",itemDye:"minecraft:orange_dye",itemNameColor:"gold",skillTYPE_txt:"ultimate"}

# Estrai informazioni abilità
function arenaproject:skills/restore/macro_call

# Cleanup
data remove storage arenaproject:game_memory temporary