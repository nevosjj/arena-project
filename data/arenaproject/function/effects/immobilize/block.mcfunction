###########################################################
## Chiamata da arenaproject:effects/immobilize/check     ##
## Esecutore: il giocatore immobilizzato                 ##
## Macro: movement_check (ID, skillTYPE_txt)             ##
## Abilità di movimento = meta.abilityEffect:"movement". ##
## Si ferma prima di spendere XP o ricarica              ##
###########################################################

data remove storage arenaproject:game_memory movement_check

# Non è di movimento: l'attivazione continua
$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(skillTYPE_txt).meta{abilityEffect:"movement"} run return fail

# Senza revoca l'abilità non si potrebbe più usare
$advancement revoke @s only arenaproject:skills/$(skillTYPE_txt)

# Feedback (non a ogni tick, se si tiene premuto)
$execute if score @s ap.antispam.$(skillTYPE_txt) matches 1.. run return 1
$scoreboard players set @s ap.antispam.$(skillTYPE_txt) 30
tellraw @s [\
    {"atlas":"minecraft:gui","sprite":"icon/unseen_notification"},\
    {"text":" >","color":"red"},\
    {"text":" Sei immobilizzato: non puoi usare abilità di movimento.","color":"gray"}\
    ]
playsound block.note_block.bass ui @s ~ ~ ~ 1 0
return 1
