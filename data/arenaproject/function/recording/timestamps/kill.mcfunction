################################################################
## Chiamata da arenaproject:health/math/incoming_damage ||    ##
## arenaproject:match/overtime/ring/kill ||                   ##
## arenaproject:match/round/vanilla_death                     ##
## Esecutore: il giocatore ucciso                             ##
## Il colpo che lo porta a 0 di vita, il Danno Anello o una   ##
## morte vanilla (/kill, vuoto)                               ##
## Evento: {event:"kill",player,killer,ability}               ##
## ability manca se l'uccisione è in corpo a corpo, killer se ##
## nessuno l'ha ucciso (nel registro: "è morto")              ##
################################################################

data modify storage arenaproject:match_recorder event set value {event:"kill"}

# Ucciso
function arenaproject:recording/timestamps/name
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:match_recorder name

# Corpo a corpo: l'attaccante ha il tag damage.dealer (arenaproject:health/auxiliary/attack_hurt)
execute if score @s ap.melee_damage matches 1.. as @a[tag=damage.dealer,limit=1] run function arenaproject:recording/timestamps/name
execute if score @s ap.melee_damage matches 1.. if entity @a[tag=damage.dealer] run data modify storage arenaproject:match_recorder event.killer set from storage arenaproject:match_recorder name

# Abilità: nome dell'attaccante e dell'abilità (arenaproject:health/types/ability_damage)
execute if score @s ap.ability_damage matches 1.. run data modify storage arenaproject:match_recorder event.killer set from storage arenaproject:game_memory damageFeedback.playerName
execute if score @s ap.ability_damage matches 1.. run data modify storage arenaproject:match_recorder event.ability set from storage arenaproject:game_memory damageFeedback.abilitySource

function arenaproject:recording/timestamps/add
data remove storage arenaproject:match_recorder name
