# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute unless score @s PZStaMa.3Wert matches 0.. run scoreboard players operation @s PZStaMa.3Wert = VarStaMa.3Variable PZStaMa.3Wert

# Die Variable für die Meter wie weit die Partikel-Funktion gehen soll, wird auf null gesetzt und im Anschluss wird die Funktion geladen. Beim zweiten Aufruf wird dies um 180° gedreht durchgeführt.
scoreboard players set VarStaMa.3Meter PZStaMa.3Wert 0
execute positioned ^ ^ ^5 run function standort-markierung:v3zone_partikel

scoreboard players set VarStaMa.3Meter PZStaMa.3Wert 0
execute rotated ~180 0 positioned ^ ^ ^5 run function standort-markierung:v3zone_partikel

# Der Rüstungsständer wird um drei Grad im Uhrzeigersinn rotiert.
teleport @s ~ ~ ~ ~3 0
