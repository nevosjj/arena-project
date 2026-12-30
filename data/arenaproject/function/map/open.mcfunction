# Apertura cancelli con le macro

# Niente chat: "Combattete!" arriva insieme (arenaproject:match/round/end_selection)
execute as @a[predicate=arenaproject:in_arena] at @s run playsound block.iron_door.open voice @s ~ ~ ~ 10 0.9
$fill $(bars1) air replace #bars
$fill $(bars2) air replace #bars