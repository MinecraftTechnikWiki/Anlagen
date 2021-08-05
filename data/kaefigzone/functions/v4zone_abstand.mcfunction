# Die Abstands-Variable wird um eins erhöht.
scoreboard players add VarKaefZ.4Abstand PZKaefZ.4Ausl 1

# Sobald die Variable gleich dem Wert der Einstellung entspricht, wird die Partikel-Funktion geladen, ansonsten wird die Abstands-Funktion erneut geladen, sofern der Wert kleiner ist.
execute if score VarKaefZ.4Abstand PZKaefZ.4Ausl = @s PZKaefZ.4Ausl run function kaefigzone:v4zone_partikel
execute if score VarKaefZ.4Abstand PZKaefZ.4Ausl < @s PZKaefZ.4Ausl positioned ^1 ^ ^-1 run function kaefigzone:v4zone_abstand
