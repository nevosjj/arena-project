#####################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt           ##
## Esecutore: il giocatore che ha colpito (damage.dealer)          ##
## Avanza ap.experience_combo: ogni ap.experience_combo_hits colpi ##
## consecutivi (comboXPhits) dà ap.experience_combo_gain XP        ##
## (comboXPgain) e azzera il contatore.                            ##
## Quel colpo infligge anche ap.experience_combo_damage danni      ##
## extra (comboDamage), sommati a ap.melee_damage della vittima    ##
## (damage.victim): attack_hurt ci aggiunge poi l'attacco.         ##
## I danni valgono anche con XP del bonus a 0.                     ##
## La vittima azzera il proprio contatore in attack_hurt.          ##
#####################################################################

# Contatore
scoreboard players add @s ap.experience_combo 1
execute if score @s ap.experience_combo < @s ap.experience_combo_hits run return 0
scoreboard players set @s ap.experience_combo 0

# Danni extra del colpo che completa la combo
scoreboard players operation @a[tag=damage.victim] ap.melee_damage += @s ap.experience_combo_damage

# XP del bonus a 0 (opzione della custom): niente scritta né suono
execute if score @s ap.experience_combo_gain matches ..0 run return 0

# XP del bonus, con quella in più della Canzone del Potere
execute store result storage arenaproject:game_memory xpStats.gain int 1 run compute entity @s integer arenaproject:experience/xp/song/combo

# Feedback
title @s times 0 5 0
title @s subtitle [{"text":"+","color":"green"},{"storage":"arenaproject:game_memory","nbt":"xpStats.gain","color":"green"},{"text":" xᴘ","color":"green"}]
title @s title ""
execute at @s run playsound minecraft:block.note_block.xylophone ui @s ~ ~ ~ 10 1.3
# Sentito da tutti, da chi ha completato la combo
execute at @s run playsound entity.player.attack.nodamage player @a ~ ~ ~ 2 0

# Statistiche post-partita (contata come XP da corpo a corpo, prima dell'aumento)
data modify storage arenaproject:game_memory xpStats.objective set value "melee_xp_generated"
function arenaproject:experience/stats with storage arenaproject:game_memory xpStats

# Già a 100: tutta l'XP è scarto (contata sopra), niente aumento
execute if score @s ap.experience_level matches 100.. run return 0

# Aggiunta di esperienza
scoreboard players operation @s ap.experience_level += @s ap.experience_combo_gain
execute if score @s ap.power_song.bonus matches 1.. run scoreboard players operation @s ap.experience_level += @s ap.power_song.bonus
execute store result storage arenaproject:game_memory temporary_exp.expGain int 1.0 run scoreboard players get @s ap.experience_level
function arenaproject:experience/macro with storage arenaproject:game_memory temporary_exp
stopsound @s * entity.player.levelup
