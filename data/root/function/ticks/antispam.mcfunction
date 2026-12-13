## Offensive
# No energia
execute if score @s ap.antispam.offensive matches 1.. run scoreboard players remove @s ap.antispam.offensive 1
# Tra un uso e l'altro
execute if score @s ap.cooldown.offensive matches 1.. run scoreboard players remove @s ap.cooldown.offensive 1

## Utility
execute if score @s ap.antispam.utility matches 1.. run scoreboard players remove @s ap.antispam.utility 1

## Support
execute if score @s ap.antispam.support matches 1.. run scoreboard players remove @s ap.antispam.support 1

## Ultimate
execute if score @s ap.antispam.ultimate matches 1.. run scoreboard players remove @s ap.antispam.ultimate 1

## Nessun bersaglio (tutti i tipi)
execute if score @s ap.antispam_target.offensive matches 1.. run scoreboard players remove @s ap.antispam_target.offensive 1
execute if score @s ap.antispam_target.utility matches 1.. run scoreboard players remove @s ap.antispam_target.utility 1
execute if score @s ap.antispam_target.support matches 1.. run scoreboard players remove @s ap.antispam_target.support 1
execute if score @s ap.antispam_target.ultimate matches 1.. run scoreboard players remove @s ap.antispam_target.ultimate 1