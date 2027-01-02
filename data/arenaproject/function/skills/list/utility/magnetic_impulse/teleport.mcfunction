# Selezione nemici nel raggio (alleati e caster esclusi tramite teamID)
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data

# Teletrasporto
execute as @a[tag=target.selected] run tp @s ~ ~ ~
# In volo col Rampino: il volo finisce qui
execute as @a[tag=target.selected,tag=grapple.active,tag=grapple.flying] run function arenaproject:skills/list/utility/grapple/cancel

# Immobilizzazione
$execute as @a[tag=target.selected] run function arenaproject:effects/immobilize/apply {duration:$(duration)}

# Chiusura ricerca
function arenaproject:skills/auxiliary/targeting/clear

# Uccisione
kill @s
