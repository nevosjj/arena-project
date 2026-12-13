# Teletrasporto con le macro

$execute as @a[tag=in_game] if score @s ap.teamID matches 1 run tp @s $(spawn1)
$execute as @a[tag=in_game] if score @s ap.teamID matches 2 run tp @s $(spawn2)