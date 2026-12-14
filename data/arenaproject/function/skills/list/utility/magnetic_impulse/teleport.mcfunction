# Selezione nemici nel raggio (alleati e caster esclusi tramite teamID)
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data

# Teletrasporto
execute as @a[tag=target.selected] run tp @s ~ ~ ~

# Immobilizzazione
$execute as @a[tag=target.selected] run function arenaproject:effects/immobilize/apply {duration:$(duration)}

# Chiusura ricerca
function arenaproject:skills/auxiliary/targeting/clear

# Uccisione
kill @s
