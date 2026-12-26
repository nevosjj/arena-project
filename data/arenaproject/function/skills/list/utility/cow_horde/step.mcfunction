#################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/tick ##
## Esecutore e posizione: l'evocazione                         ##
## Macro: stepInterval (tick tra un passo e l'altro)           ##
#################################################################

playsound entity.cow.step neutral @a ~ ~ ~ 0.5 1.2
$scoreboard players set @s ap.counter.utility2 $(stepInterval)
