# Die Variable wird hochgezählt und anschließend wird geprüft ob sie gleich dem Wert der Reichweite entspricht, sodass Partikel entstehen, ansonsten wird die Partikel-Funktion in Blickrichtung um einen Meter nach vorne erneut aufgerufen.
scoreboard players add VarStaMa.3Meter PZStaMa.3Wert 5
execute if score VarStaMa.3Meter PZStaMa.3Wert = @s PZStaMa.3Wert run particle minecraft:totem_of_undying ~ ~ ~ 0 0 0 0.1 10 force @a[distance=..50]
execute if score VarStaMa.3Meter PZStaMa.3Wert <= @s PZStaMa.3Wert positioned ^ ^ ^5 run function standort-markierung:v3zone_partikel
