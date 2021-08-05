# Die Partikel werden erzeugt.
particle minecraft:campfire_cosy_smoke ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..50]

# Die Längen-Variable wird um eins erhöht und anschließend wird geprüft ob diese kleiner als die maximale Länge ist. Solange das der Fall ist, wird die Partikel-Funktion erneut um einen Meter in Blickrichtung versetzt selbst aufgerufen.
scoreboard players add VarKaefZ.4Laenge PZKaefZ.4Ausl 1
execute if score VarKaefZ.4Laenge PZKaefZ.4Ausl < @s PZKaefZ.4Ausl positioned ^ ^ ^1 run function kaefigzone:v4zone_partikel
