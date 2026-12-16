tellraw @s [\
    {"atlas":"minecraft:gui","sprite":"icon/unseen_notification"},\
    {"text":" >","color":"red"},\
    {"text":" Non c'è nessun bersaglio.","color":"gray"}\
    ]
playsound block.note_block.bass ui @s ~ ~ ~ 1 0
$scoreboard players set @s ap.antispam_target.$(skillTYPE_txt) 10