######################################################################
## Chiamata da skills:auxiliary/targeting/apply_heal (regen_heal)   ##
## || match:events/powerup/types/heal/pick                          ##
## Esecutore: il giocatore che riceve la cura rigenerativa          ##
## Macro: power                                                     ##
## Somma $(power) a ap.stat.regeneration_pool (le pool si sommano). ##
######################################################################

$scoreboard players add @s ap.stat.regeneration_pool $(power)
