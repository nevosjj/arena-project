###########################################################
## Chiamata da match:events/overtime                     ##
## In overtime non si generano più potenziamenti: si     ##
## fermano attesa e anteprima (via marker e zona).       ##
## Un potenziamento già in campo resta raccoglibile, ma  ##
## raccolta o scadenza non fanno ripartire il ciclo      ##
## (#overtime bool). Furie attive invariate.             ##
###########################################################

# Attesa e anteprima
stopwatch remove match:powerup/cycle
stopwatch remove match:powerup/incoming
kill @e[type=marker,tag=powerup.incoming]
kill @e[type=block_display,tag=powerup.zone]

# Sidebar (se non c'è niente in campo)
execute unless entity @e[type=marker,tag=powerup.active] run function match:display/powerup/none
