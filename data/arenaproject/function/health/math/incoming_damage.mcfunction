##########################################################################
## Chiamato da arenaproject:health/types/melee_damage || ability_damage ##
## La funzione gestisce il danno totale ricevuto tra melee e abilità    ##
##########################################################################

# Ignora completamente se il round è finito
execute if data storage arenaproject:game_memory round{ended:1b} run function arenaproject:health/math/nullify

# Anti-camp: riparte da zero per chi subisce e per chi colpisce, anche se la barriera assorbe
# (a round finito nullify ha già tolto gli score)
execute if score @s ap.incoming_damage matches 0.. run function arenaproject:match/anticamp/reset
execute if score @s ap.melee_damage matches 0.. as @a[tag=damage.dealer] run function arenaproject:match/anticamp/reset
$execute if score @s ap.ability_damage matches 0.. as @a[name="$(playerName)"] run function arenaproject:match/anticamp/reset

# DANNO PURO (tag damage.pure, da arenaproject:health/types/ability_damage): niente difese, barriera, Furia né Debolezza.
# L'Overtime invece lo amplifica

# Berserk dell'attaccante: ap.incoming_damage * (100 + bonus) / 100
    # Melee: l'attaccante ha il tag damage.dealer | Abilità: l'attaccante si trova dal nome (playerName)
execute unless entity @s[tag=damage.pure] if score @s ap.melee_damage matches 1.. if entity @a[tag=damage.dealer,tag=powerup.berserk] store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/berserk
$execute unless entity @s[tag=damage.pure] if score @s ap.ability_damage matches 1.. if entity @a[name="$(playerName)",tag=powerup.berserk] store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/berserk

# Debolezza dell'attaccante: danni ridotti (almeno 1), attaccante come sopra
tag @s add weakness.victim
execute unless entity @s[tag=damage.pure] if score @s ap.incoming_damage matches 1.. if score @s ap.melee_damage matches 1.. as @a[tag=damage.dealer,scores={ap.effect.weakness=1..},limit=1] run function arenaproject:effects/weakness/reduce
$execute unless entity @s[tag=damage.pure] if score @s ap.incoming_damage matches 1.. if score @s ap.ability_damage matches 1.. as @a[name="$(playerName)",scores={ap.effect.weakness=1..},limit=1] run function arenaproject:effects/weakness/reduce
tag @s remove weakness.victim

# Moltiplicatore overtime: ap.incoming_damage * (100 + #overtime ap.multiplier) / 100
execute store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/overtime

# Rimozione danni resistenza danni
execute unless entity @s[tag=damage.pure] unless score @s ap.stat.defense matches 0 run function arenaproject:health/math/halve_damage

# Armatura cactus: metà del colpo diventa spine (il danno puro lo ignora)
execute unless entity @s[tag=damage.pure] if score @s ap.incoming_damage matches 1.. if entity @s[tag=cactus_armor.active] run function arenaproject:skills/list/ultimate/cactus_armor/absorb

# Barriera: il colpo va su di lei, il resto della funzione si salta (il danno puro la ignora)
execute unless entity @s[tag=damage.pure] if score @s ap.incoming_damage matches 1.. if score @s ap.stat.barrier matches 1.. run return run function arenaproject:effects/barrier/absorb with storage arenaproject:game_memory damageFeedback

# Feedback
$execute unless entity @s[tag=damage.pure] if score @s ap.ability_damage matches 1.. if score @s ap.pref.chat_damage matches 1 run \
    tellraw @s [ \
    {"atlas":"minecraft:gui","sprite":"mob_effect/wither"},\
    {"text":" > ","color":"dark_gray","bold":false},\
    {"text":"-","color":"red","bold":false},\
    {"score":{objective:"ap.incoming_damage","name":"@s"},"color":"dark_red","bold":false},\
    {"text":" da ","color":"gray","bold":false},\
    {"text":"$(abilitySource)"},\
    {"text":" di ","color":"gray","bold":false},\
    {"text":"$(playerName)"},\
    {"text":"!","color":"gray","bold":false},\
    ]
# Danno puro: numero bianco
$execute if entity @s[tag=damage.pure] if score @s ap.ability_damage matches 1.. if score @s ap.pref.chat_damage matches 1 run \
    tellraw @s [ \
    {"atlas":"minecraft:gui","sprite":"mob_effect/wither"},\
    {"text":" > ","color":"dark_gray","bold":false},\
    {"text":"-","color":"white","bold":false},\
    {"score":{objective:"ap.incoming_damage","name":"@s"},"color":"white","bold":false},\
    {"text":" da ","color":"gray","bold":false},\
    {"text":"$(abilitySource)"},\
    {"text":" di ","color":"gray","bold":false},\
    {"text":"$(playerName)"},\
    {"text":"!","color":"gray","bold":false},\
    ]

# Feedback in-game text_display
execute store result storage arenaproject:game_memory damageFeedback.text int 1.0 run scoreboard players get @s ap.incoming_damage
execute at @s run function arenaproject:health/texts/damage with storage arenaproject:game_memory damageFeedback

## ABILITA
# Catena Vampirica check
execute at @s as @e[type=marker,tag=vampiric_chain.marker,distance=..96] run function arenaproject:skills/list/support/vampiric_chain/heal with entity @s data

# Vita tolta davvero dal colpo, in ap.temp: vita prima meno vita dopo
scoreboard players operation @s ap.temp = @s ap.stat.current_health

# Rimozione
scoreboard players operation @s ap.stat.current_health -= @s ap.incoming_damage

# La vita non scende mai sotto lo zero
execute if score @s ap.stat.current_health matches ..-1 run scoreboard players set @s ap.stat.current_health 0

# Immortale dal menu admin (arenaproject:admin/main/immortal): i danni arrivano, la vita resta almeno a 1
execute if entity @s[tag=admin.immortal] if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1

scoreboard players operation @s ap.temp -= @s ap.stat.current_health

## STATISTICHE POST-PARTITA
# Danno netto: la vita tolta davvero (ap.temp), senza l'eccesso del colpo mortale
# Corpo a corpo: l'attaccante ha il tag damage.dealer (arenaproject:health/auxiliary/attack_hurt)
execute if score @s ap.melee_damage matches 1.. run scoreboard players operation @s ap.poststat.melee_damage_received += @s ap.temp
execute if score @s ap.melee_damage matches 1.. run scoreboard players operation @a[tag=damage.dealer] ap.poststat.melee_inflicted += @s ap.temp
# Abilità: l'attaccante si trova dal nome (playerName)
execute if score @s ap.ability_damage matches 1.. run scoreboard players operation @s ap.poststat.ability_damage_received += @s ap.temp
$execute if score @s ap.ability_damage matches 1.. run tag $(playerName) add damage.ability_dealer
scoreboard players operation @a[tag=damage.ability_dealer] ap.poststat.ability_inflicted += @s ap.temp
tag @a[tag=damage.ability_dealer] remove damage.ability_dealer

# Riepilogo della morte: segna il colpo (dopo la vita: riconosce quello mortale)
execute if score @s ap.incoming_damage matches 1.. run function arenaproject:health/recap/hit with storage arenaproject:game_memory damageFeedback
scoreboard players reset @s ap.temp

# Pool di rigenerazione: ogni colpo con danno > 0 toglie regenDrain (overtime escluso, non passa da qui)
execute if score @s ap.incoming_damage matches 1.. if score @s ap.stat.regeneration_pool matches 1.. run function arenaproject:health/regeneration/drain

# Aumento danni recenti
scoreboard players operation @s ap.recent_damage += @s ap.incoming_damage

# Reset dei danni recenti
scoreboard players set @s ap.recent_damage.timer 1

# Aggiornamento sidebar
function arenaproject:match/display/update

# Aggiornamento actionbar
function arenaproject:health/auxiliary/actionbar

# Registrazione: uccisione (timestamps), prima del flusso di morte
execute if score @s[tag=!round.dead] ap.stat.current_health matches ..0 run function arenaproject:recording/timestamps/kill

# Uccisore (ap.killer), per il giustiziamento. Prima dell'uovo: se poi l'uovo si rompe, vale ancora
execute if score @s[tag=!round.dead] ap.stat.current_health matches ..0 run function arenaproject:health/deaths/killer with storage arenaproject:game_memory damageFeedback

# Uovo di fenice: se ne ha uno parte la rinascita (mette round.dead, e la morte normale qui sotto si salta)
execute if score @s[tag=!round.dead] ap.stat.current_health matches ..0 at @s run function arenaproject:skills/list/ultimate/phoenix_egg/check_death

# Controllo morte
execute if score @s[tag=!round.dead] ap.stat.current_health matches ..0 at @s run function arenaproject:health/deaths/health

# Reset
data remove storage arenaproject:game_memory damageFeedback
scoreboard players reset @s ap.melee_damage
scoreboard players reset @s ap.ability_damage
scoreboard players reset @s ap.incoming_damage

# Cura
effect give @s instant_health 1 10 true
