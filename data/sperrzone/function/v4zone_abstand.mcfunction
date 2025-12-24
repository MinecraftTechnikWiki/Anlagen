# Die Abstands-Variable wird um eins erhöht.
scoreboard players add VarSperrZ.4Abstand PZSperrZ.4Ausl 1

# Sobald die Variable gleich dem Wert der Einstellung entspricht, wird die Partikel-Funktion geladen, ansonsten wird die Abstands-Funktion erneut geladen, sofern der Wert kleiner ist.
execute if score VarSperrZ.4Abstand PZSperrZ.4Ausl = @s PZSperrZ.4Ausl run function sperrzone:v4zone_partikel
execute if score VarSperrZ.4Abstand PZSperrZ.4Ausl < @s PZSperrZ.4Ausl positioned ^1 ^ ^-1 run function sperrzone:v4zone_abstand
