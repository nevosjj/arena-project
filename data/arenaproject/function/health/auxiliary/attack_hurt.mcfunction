## TECNICO
# Rimozione advancement
advancement revoke @s only arenaproject:health/attack

# Presentazione sullo stand: i colpi non contano (di norma non arrivano nemmeno: squadra ap.intro senza fuoco amico)
execute if stopwatch arenaproject:match/intro 0.. run return 0

# Colpo di spada già contato da meno di 10 tick (ap.sword.iframes): questo non vale. Il gioco lascia passare
# i colpi più forti dell'ultimo, come un critico o un clic più carico. La guardia di Disarmo para comunque
execute if score @s ap.sword.iframes matches 1.. unless entity @s[tag=disarm.guard] run return run tag @s add hit.silence

# Assegnazione tags
tag @s add damage.victim
execute on attacker run tag @s add damage.dealer

# Disarmo: guardia alzata, il colpo non conta (toglie lei i tag). A round finito non ci sono danni da parare
execute if entity @s[tag=disarm.guard] unless data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/disarm/parry/melee

# Il colpo conta: per 10 tick gli altri colpi di spada no (scende in arenaproject:tick/main)
scoreboard players set @s ap.sword.iframes 10

## ESPERIENZA
# Assegnazione esperienza per l'attacco
execute as @a[tag=damage.dealer] run function arenaproject:experience/attack

## COMBO
# Aumento della combo
execute on attacker run scoreboard players add @s ap.stat.combo 1
# Annullamento combo
execute on attacker if score @s ap.stat.combo > @s ap.poststat.best_combo run scoreboard players operation @s ap.poststat.best_combo = @s ap.stat.combo
scoreboard players set @s ap.stat.combo 0
# Bonus combo (XP e danni extra): l'attaccante avanza, la vittima perde il contatore
execute as @a[tag=damage.dealer] run function arenaproject:experience/combo
# Colpi della combo aggiornati subito nell'actionbar (la vittima la aggiorna arenaproject:health/math/incoming_damage)
execute as @a[tag=damage.dealer] run function arenaproject:health/auxiliary/actionbar
scoreboard players set @s ap.experience_combo 0

## MATEMATICA
# Operazione
scoreboard players operation @a[tag=damage.victim] ap.melee_damage += @a[tag=damage.dealer] ap.stat.attack
# Pugno dello slime: attacco extra
execute if entity @a[tag=damage.dealer,tag=slime_punch.active] run function arenaproject:skills/list/utility/slime_punch/attack
# Chiamata funzione 
function arenaproject:health/types/melee_damage

## ABILITA
# Zanne cremisi: dopo il corpo a corpo, una carica dell'attaccante diventa danno abilità (non se il colpo ha ucciso: in 2v2 il round continua)
execute if entity @s[tag=!round.dead] if entity @a[tag=damage.dealer,tag=crimson_fangs.active] unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:skills/list/offensive/crimson_fangs/hit

# Pozione del Ghiaccio: Rallentamento e Debolezza a chi è ancora vivo
execute if entity @s[tag=!round.dead] if entity @a[tag=damage.dealer,tag=powerup.ice] unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:powerup/types/ice/hit with storage arenaproject:match_data mode.powerups[{name:"ice"}]

# Pugno dello slime: il colpo lo consuma e la vittima vola
execute if entity @a[tag=damage.dealer,tag=slime_punch.active] unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:skills/list/utility/slime_punch/hit

# Reset tags
execute on attacker run tag @s remove damage.dealer
tag @s remove damage.victim