#########################################################
## Chiamata da arenaproject:powerup/logic/spawn        ##
## Esecutore e posizione: il marker in anteprima       ##
## Macro: i data del marker (type)                     ##
## Il potenziamento appare con il visual del suo tipo. ##
#########################################################

# Un solo potenziamento in campo
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=marker,tag=powerup.active]

# Fine dell'anteprima: via la zona
kill @e[type=block_display,tag=powerup.zone]

# Stato
tag @s remove powerup.incoming
tag @s add powerup.active

# Animazione (39: la fluttuazione parte al primo tick)
scoreboard players set @s ap.powerup.anim_timer 39

# Pozione
$function arenaproject:powerup/logic/visual with storage arenaproject:match_data mode.powerups[{name:"$(type)"}]

# Feedback
particle firework ~ ~0.8 ~ 0.1 0.1 0.1 0.15 40 force
playsound block.trial_spawner.spawn_item ambient @a ~ ~ ~ 2 1.4

# Registrazione: comparsa (timestamps)
$function arenaproject:recording/timestamps/powerup_spawn {type:"$(type)"}

# Sidebar
$function arenaproject:powerup/display/field with storage arenaproject:match_data mode.powerups[{name:"$(type)"}]
