# Die Variable für die Meter wie weit die Partikel-Funktion gehen soll, wird auf null gesetzt und im Anschluss wird die Funktion geladen.
scoreboard players set VarSperrZ.3Meter PZSperrZ.3Ausl 0
execute positioned ^ ^ ^1 run function sperrzone:v3zone_partikel

scoreboard players set VarSperrZ.3Meter PZSperrZ.3Ausl 0
execute rotated ~180 0 positioned ^ ^ ^1 run function sperrzone:v3zone_partikel

# Der Rüstungsständer wird um drei Grad im Uhrzeigersinn rotiert.
teleport @s ~ ~ ~ ~3 0
