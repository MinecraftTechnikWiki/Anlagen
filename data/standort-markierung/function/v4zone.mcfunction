# Die Variable wird um eins erhöht um die Rekursion zu zählen.
scoreboard players add VarStaMa.4Zahl PZStaMa.4Wert 1

# Der Abstands-Wert für die Diagonale wird auf null gesetzt und die Längen-Variable erhält die aktuelle Größe als Wert um anschließend sie zu negieren. Daraufhin wird die Abstands-Funktion geladen, die dafür sorgt, dass eine der vier Eckpunkte über die Diagonalen erreicht wird.
scoreboard players set VarStaMa.4Abstand PZStaMa.4Wert 0
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert = @s PZStaMa.4Wert
scoreboard players operation VarStaMa.4Laenge PZStaMa.4Wert *= KonstStaMa.4MINUSEINS PZStaMa.4Wert
execute positioned ^5 ^ ^-5 run function standort-markierung:v4zone_abstand

# Die Funktion ruft sich selbst auf, dabei wird die Ausrichtung um 90° gedreht.
execute if score VarStaMa.4Zahl PZStaMa.4Wert matches 1..3 rotated ~90 0 run function standort-markierung:v4zone
execute if score VarStaMa.4Zahl PZStaMa.4Wert matches 4.. run scoreboard players set VarStaMa.4Zahl PZStaMa.4Wert 0
