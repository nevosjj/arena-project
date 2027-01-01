#########################################################
## Chiamata da arenaproject:lobby/on_leave             ##
## Un giocatore è uscito, ma ogni squadra ha ancora    ##
## qualcuno online (2v2): la partita continua. Se      ##
## l'uscito era l'ultimo vivo della sua squadra il     ##
## round finisce qui (team_check, poi check_life senza ##
## aspettare l'animazione: l'uscito non ne ha una)     ##
#########################################################

tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Un giocatore è uscito: la partita continua.","color":"gray","bold":false}]

# Solo in combattimento: in pausa il round è già finito, a cancelli chiusi sono tutti vivi: i due controlli non fanno niente
function arenaproject:match/round/team_check
function arenaproject:match/round/check_life
