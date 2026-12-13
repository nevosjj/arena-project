tellraw @s [\
    {"atlas":"minecraft:gui","sprite":"icon/unseen_notification"},\
    {"text":" >","color":"red"},\
    {"text":" Non hai abbastanza energia.","color":"gray"},\
    ]

tag @s remove offensive.cooldown.failed
playsound block.note_block.bass ui @s ~ ~ ~ 1 0
scoreboard players set @s ap.antispam.offensive 30