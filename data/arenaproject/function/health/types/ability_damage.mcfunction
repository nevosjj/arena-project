######################################################################
## Funzione che applica danni di abilità                            ##
## Chiamato da arenaproject:skills/auxiliary/targeting/apply_damage ##
######################################################################


## DANNO PURO (pure:1b nei data della fonte, es. inchiostro arcobaleno): solo l'Overtime lo cambia,
## niente difese, barriera, Furia né Debolezza (arenaproject:health/math/incoming_damage); Favore Stellare non reagisce. Testo bianco
execute if data storage arenaproject:game_memory targetSource{pure:1b} run tag @s add damage.pure

# Trasformazione danni
scoreboard players operation @s ap.incoming_damage += @s ap.ability_damage

## Operazione moltiplicatori
# Positivi (debuff di chi subisce): nessuno per ora
# Negativi (buff di chi subisce)
    # Difesa abilità: danno assorbito (poststat) PRIMA di ridurre, poi ap.incoming_damage * max(0, 100 - ap.stat.ability_defense) / 100
execute unless entity @s[tag=damage.pure] if score @s ap.stat.ability_defense matches 1.. store result score @s ap.poststat.damage_halved run compute entity @s integer arenaproject:health/damage/ability_halved_total
execute unless entity @s[tag=damage.pure] if score @s ap.stat.ability_defense matches 1.. store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/ability_defense

# Display danno. Più basso del colpo di spada più debole (attacco 0.00000001 in arenaproject:match/setup/attributes,
# un quinto se il clic non è carico): per 10 tick il gioco scarta i colpi che non superano l'ultimo, e la spada non conterebbe
damage @s 0.000000001 generic

# Suoni del colpo (dopo damage, che fa partire quello vanilla)
function arenaproject:health/sounds/hit {sound:"block.ice_crystal.break",pitch:1.7}

# Feedback
$data modify storage arenaproject:game_memory damageFeedback.abilitySource set value "$(name)"
$data modify storage arenaproject:game_memory damageFeedback.playerName set value "$(playerName)"

# Simulatore danno per cercare l'origine e dare feedback
function arenaproject:health/auxiliary/ability_source with storage arenaproject:game_memory damageFeedback

# Funzione danni
function arenaproject:health/math/incoming_damage with storage arenaproject:game_memory damageFeedback

## Abilità che reagiscono al colpo (dopo il danno: la cura della stella non va sprecata a vita piena)
# Favore Stellare: consuma una stella e cura
execute if entity @s[tag=stellar_favor.active,tag=!damage.pure] run function arenaproject:skills/list/support/stellar_favor/absorb

tag @s remove damage.pure
