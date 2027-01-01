#######################################################################
## Chiamata da arenaproject:match/clean/skill_state                  ##
## Rimuove i tag con l'ID del giocatore (es. switch_user.$(ID)).     ##
## Pulisce @a: alcuni tag stanno sul bersaglio con l'ID di @s.       ##
## Un tag nuovo va scritto anche in arenaproject:match/clean/id_tags ##
#######################################################################

# Favore Stellare: stelle e dati della cura
$execute as @e[tag=stellar_favor.part,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/support/stellar_favor/star/remove
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].stellar

# Condizioni e bersagli dell'attivazione
$tag @a remove offensive.condition.user_$(ID)
$tag @a remove utility.condition.user_$(ID)
$tag @a remove support.condition.user_$(ID)
$tag @a remove ultimate.condition.user_$(ID)
$tag @a remove offensive.skill_target.$(ID)
$tag @a remove utility.skill_target.$(ID)
$tag @a remove support.skill_target.$(ID)
$tag @a remove ultimate.skill_target.$(ID)

# Offensive
$tag @a remove freeze_breath_$(ID).victim
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].fangs
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].charging
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].ink

# Support
$tag @a remove vampiric_chain_user.$(ID)
$tag @a remove vampiric_chain_target.$(ID)

# Utility
$tag @a remove switch_user.$(ID)
$tag @a remove switch_target.$(ID)

# Selezione e animazioni
$tag @a remove minecart_couple_$(ID)
$tag @a remove animation.loser_$(ID)
