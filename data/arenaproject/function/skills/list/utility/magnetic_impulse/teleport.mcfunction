# Selezione nemici nel raggio (alleati e caster esclusi tramite teamID)
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data

# Teletrasporto
execute as @a[tag=target.selected] run tp @s ~ ~ ~

# Stordimento
# -1 add_multiplied_total = x0: resta 0 anche se stackato con altre immobilizzazioni
$scoreboard players set @a[tag=target.selected] ap.magnetic_impulse.counter $(duration)
tag @a[tag=target.selected] add magnetic_impulse.immobilized
execute as @a[tag=target.selected] run attribute @s movement_speed modifier add arenaproject:magnetic_impulse/immobilize -1 add_multiplied_total
execute as @a[tag=target.selected] run attribute @s jump_strength modifier add arenaproject:magnetic_impulse/immobilize -1 add_multiplied_total

# Chiusura ricerca
function arenaproject:skills/auxiliary/targeting/clear

# Uccisione
kill @s
