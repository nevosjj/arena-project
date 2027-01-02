####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/wait ##
## Esecutore e posizione: il caster, che ha rilasciato il tasto   ##
## Da qui può riattivare. Un clic breve dato appena il gancio ha  ##
## preso conta subito; una pressione lunga è quella del lancio    ##
####################################################################

tag @s add grapple.armed
execute if score @s ap.grapple.presses matches 1..6 run function arenaproject:skills/list/utility/grapple/press
