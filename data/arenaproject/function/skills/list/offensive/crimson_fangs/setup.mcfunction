#######################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/init ##
## Esecutore: il caster | Macro: data del marker                     ##
## (chargeCost, maxCharges, duration, range, speed, ID)              ##
#######################################################################

# Cariche (ap.counter.offensive): si ricalcolano da capo, non si sommano a quelle rimaste
$function arenaproject:skills/auxiliary/charges/spend {chargeCost:$(chargeCost),maxCharges:$(maxCharges),objective:"ap.counter.offensive"}

# Durata in tick (ap.duration.offensive): riparte a ogni attivazione
$scoreboard players set @s ap.duration.offensive $(duration)

# Portata extra: spada con attack_range = 3 (base) + range
$data modify storage arenaproject:game_memory sword.reach set compute default float {type:"minecraft:add",inputs:[3,$(range)]}
function arenaproject:skills/auxiliary/sword/give with storage arenaproject:game_memory sword
data remove storage arenaproject:game_memory sword

# Velocità (+speed, a prescindere dalle cariche): si rimette a ogni attivazione
attribute @s minecraft:movement_speed modifier remove arenaproject:crimson_fangs/speed
$attribute @s minecraft:movement_speed modifier add arenaproject:crimson_fangs/speed $(speed) add_multiplied_base

# Fonte dei colpi: i data del marker (name, playerName, powers, abilityType, abilityName),
# usati da hit come targetSource (source consuma powers un colpo alla volta).
# Riattivandola la lista riparte intera. Li toglie end (o match/clean/macro_tags)
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].fangs set from entity @e[type=marker,distance=..4,limit=1,sort=nearest,tag=crimson_fangs.marker] data
