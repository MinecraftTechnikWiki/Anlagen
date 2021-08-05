# Der Totem-Partikel wird erzeugt.
particle minecraft:totem_of_undying ~ ~ ~ 0 0 0 0.1 3 force @a[distance=..50]

# Die Längen-Variable wird um eins erhöht und anschließend wird geprüft ob diese kleiner als die maximale Länge ist. solange das der Fall ist, wird die Partikel-Funktion erneut selbst aufgerufen.
scoreboard players add VarStaMa.4Laenge PZStaMa.4Wert 1
execute if score VarStaMa.4Laenge PZStaMa.4Wert < @s PZStaMa.4Wert positioned ^ ^ ^1 run function standort-markierung:v4zone_partikel
