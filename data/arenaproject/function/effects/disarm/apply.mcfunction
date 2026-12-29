###########################################################################
## Chiamata da skills/list/utility/disarm/parry/disarm, o da comando     ##
## Esecutore e posizione: il giocatore disarmato                         ##
## Macro: lock (tick prima di poterla raccogliere), away (tick prima che ##
## torni da sola, contati dall'inizio), spread (metà lato della zona in  ##
## cui cade, in blocchi)                                                 ##
## Disarmo: la spada vola via e si pianta lì vicino. Senza spada niente  ##
## colpi e niente offensiva; controllo, supporto e suprema restano.      ##
## Chi è già disarmato non riparte da capo                               ##
## ap.effect.disarmed -> tick al ritorno automatico                      ##
## ap.disarm.lock     -> tick a quando si può raccogliere                ##
###########################################################################

# Già disarmato, o fuori dal combattimento
execute if score @s ap.effect.disarmed matches 0.. run return 0
execute unless entity @s[tag=energy.activated] run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$scoreboard players set @s ap.effect.disarmed $(away)
$scoreboard players set @s ap.disarm.lock $(lock)

# Spada
$function arenaproject:effects/disarm/sword/launch {spread:$(spread)}
execute unless score @s ap.effect.stunned matches 0.. run function arenaproject:effects/disarm/items

# Feedback
playsound item.trident.throw player @a ~ ~ ~ 2 1.5
playsound entity.player.attack.sweep player @a ~ ~ ~ 1 1.6
function arenaproject:head_text/status {id:"disarmed",text:"DISARMATO",color:"#C62828"}
function arenaproject:health/auxiliary/actionbar
