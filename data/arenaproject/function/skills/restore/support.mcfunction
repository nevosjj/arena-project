# Reset
tag @s remove support_down
scoreboard players reset @s ap.cooldown.support_timer

# Melodia, se l'avviso è attivo (arenaproject:melody/tick)
execute if score @s ap.pref.supp_ready matches 1 run scoreboard players set @s ap.melody.supp 0

# Inizializzazione ristorso oggetto e dati temporanei
data modify storage arenaproject:game_memory temporary.restore merge value {itemIndex:"2",itemDye:"minecraft:green_dye",itemNameColor:"dark_green",skillTYPE_txt:"support"}

# Estrai informazioni abilità
function arenaproject:skills/restore/macro_call

# Cleanup
data remove storage arenaproject:game_memory temporary