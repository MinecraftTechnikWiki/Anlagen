# Wenn der Rüstungsständer noch keinen Wert besitzt, erhält er den, der zuletzt vom Spieler eingestellt wurde.
execute unless score @s PZStaMa.4Wert matches 0.. run scoreboard players operation @s PZStaMa.4Wert = VarStaMa.4Variable PZStaMa.4Wert

# Der Abstands-Wert für die Diagonale wird auf null gesetzt und die Längen-Variable erhält die aktuelle Größe als Wert um anschließend sie zu negieren. Daraufhin wird die Abstands-Funktion geladen, die dafür sorgt, dass eine der vier Eckpunkte über die Diagonalen erreicht wird.
scoreboard players set VarStaMa.4Abstand PZStaMa.4Wert 0
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert = @s PZStaMa.4Wert
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert *= KonstStaMa.4MINUSEINS PZStaMa.4Wert
execute positioned ^5 ^ ^-5 run function standort-markierung:v4abstand

scoreboard players set VarStaMa.4Abstand PZStaMa.4Wert 0
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert = @s PZStaMa.4Wert
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert *= KonstStaMa.4MINUSEINS PZStaMa.4Wert
execute rotated ~90 ~ positioned ^5 ^ ^-5 run function standort-markierung:v4abstand

scoreboard players set VarStaMa.4Abstand PZStaMa.4Wert 0
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert = @s PZStaMa.4Wert
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert *= KonstStaMa.4MINUSEINS PZStaMa.4Wert
execute rotated ~180 ~ positioned ^5 ^ ^-5 run function standort-markierung:v4abstand

scoreboard players set VarStaMa.4Abstand PZStaMa.4Wert 0
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert = @s PZStaMa.4Wert
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert *= KonstStaMa.4MINUSEINS PZStaMa.4Wert
execute rotated ~270 ~ positioned ^5 ^ ^-5 run function standort-markierung:v4abstand
