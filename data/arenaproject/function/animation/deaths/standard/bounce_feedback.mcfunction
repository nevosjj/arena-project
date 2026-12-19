######################################################
## Chiamata da animation/deaths/standard/bounce     ##
## Posizione: la testa | Macro: volume, pitch, dust ##
## Un "boing" e un colpo di xilofono (lo strumento  ##
## delle ossa), più la polvere                      ##
######################################################

$playsound entity.slime.jump player @a ~ ~ ~ $(volume) $(pitch)
$playsound block.note_block.xylophone player @a ~ ~ ~ $(volume) $(pitch)
$particle poof ~ ~0.2 ~ 0.15 0.1 0.15 0.04 $(dust) force
$particle dust_plume ~ ~0.2 ~ 0.15 0.1 0.15 0.05 $(dust) force
