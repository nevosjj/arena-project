############################################################
## Chiamata da arenaproject:skills/cooldowns/{utility,    ##
## support,ultimate} || arenaproject:skills/activations/  ##
## flow/unavailable                                       ##
## Esecutore: il giocatore con ap.pref.bar_cooldowns = 2  ##
## Macro: slot (1-3), type                                ##
## Quantità del vetro IN RICARICA = secondi rimasti       ##
## (ap.cooldown.<type>_timer; sopra 99 resta 99, il       ##
## max_stack_size del vetro). Si cambia la copia in       ##
## enderchest.1<slot> e slots/fix la rimette in hotbar:   ##
## con più vetri, Q ne butta uno e dividere la pila crea  ##
## doppioni, ma lo slot non resta vuoto e slots/check non ##
## se ne accorge. fix toglie i doppioni e i vetri a terra ##
############################################################

$execute unless items entity @s enderchest.1$(slot) *[custom_data~{ap_slot:$(slot)}] run return fail
# Secondi in storage, poi un numero fisso nel modificatore (dalla 26.4 il modificatore vuole la chiave type, non function). Massimo 99
$execute store result storage arenaproject:game_memory glass.count int 1 run scoreboard players get @s ap.cooldown.$(type)_timer
$execute if score @s ap.cooldown.$(type)_timer matches 100.. run data modify storage arenaproject:game_memory glass.count set value 99
$data modify storage arenaproject:game_memory glass.slot set value $(slot)
function arenaproject:skills/cooldowns/glass_count with storage arenaproject:game_memory glass
data remove storage arenaproject:game_memory glass

# Da storditi la hotbar ha le patate: la copia la rimette arenaproject:effects/stun/end
execute if score @s ap.effect.stunned matches 0.. run return 0
$function arenaproject:skills/auxiliary/slots/fix {slot:$(slot),type:"$(type)"}
