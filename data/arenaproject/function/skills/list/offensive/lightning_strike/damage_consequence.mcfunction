# Feedback particellare
playsound entity.player.attack.strong player @a ~ ~ ~ 2 1.2
particle instant_effect{color:[1.0,0.0,0.0],power:1.0} ~ ~1 ~ 0 0 0 0.1 10 force

# Immobilizzazione (solo giocatori)
execute unless entity @s[type=player] run return 0
$function arenaproject:effects/immobilize/apply {duration:$(duration)}
