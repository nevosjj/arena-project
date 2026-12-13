##########################################
## Funzione tick dei manichini della morte
##########################################

# Auto-uccisione
$execute if score @s ap.animation matches ..0 run return run function arenaproject:animation/deaths/$(death_animation)/kill

# Rimozione animazione
scoreboard players remove @s ap.animation 1

# Tick animazione
$function arenaproject:animation/deaths/$(death_animation)/tick