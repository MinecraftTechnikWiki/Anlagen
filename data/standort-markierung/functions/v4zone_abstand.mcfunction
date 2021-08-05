# Die Abstands-Variable wird um fünf erhöht.
scoreboard players add VarStaMa.4Abstand PZStaMa.4Wert 5

# Sobald die Variable gleich dem Wert der Einstellung entspricht, wird die Partikel-Funktion geladen, ansonsten wird die Abstands-Funktion erneut geladen, sofern der Wert kleiner ist.
execute if score VarStaMa.4Abstand PZStaMa.4Wert = @s PZStaMa.4Wert run function standort-markierung:v4zone_partikel
execute if score VarStaMa.4Abstand PZStaMa.4Wert < @s PZStaMa.4Wert positioned ^5 ^ ^-5 run function standort-markierung:v4zone_abstand
