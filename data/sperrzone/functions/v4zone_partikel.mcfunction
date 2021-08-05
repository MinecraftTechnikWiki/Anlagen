# Das Lagerfeuer-Partikel wird erzeugt.
particle minecraft:campfire_cosy_smoke ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..50]

# Die Längen-Variable wird um eins erhöht und anschließend wird geprüft ob diese kleiner als die maximale Länge ist. Solange das der Fall ist, wird die Partikel-Funktion erneut um einen Meter in Blickrichtung versetzt selbst aufgerufen.
scoreboard players add VarSperrZ.4Laenge PZSperrZ.4Ausl 1
execute if score VarSperrZ.4Laenge PZSperrZ.4Ausl < @s PZSperrZ.4Ausl positioned ^ ^ ^1 run function sperrzone:v4zone_partikel
