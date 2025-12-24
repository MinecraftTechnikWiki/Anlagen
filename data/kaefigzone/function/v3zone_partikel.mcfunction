# Die Variable wird hochgezählt und anschließend wird geprüft ob sie gleich dem Wert der Reichweite entspricht, sodass Partikel entstehen, ansonsten wird die Partikel-Funktion in Blickrichtung um einen Meter nach vorne erneut aufgerufen.
scoreboard players add VarKaefZ.3Meter PZKaefZ.3Ausl 1
execute if score VarKaefZ.3Meter PZKaefZ.3Ausl = @s PZKaefZ.3Ausl run particle minecraft:campfire_cosy_smoke ~ ~ ~ 0 0 0 0 1 force @a[distance=..50]
execute if score VarKaefZ.3Meter PZKaefZ.3Ausl <= @s PZKaefZ.3Ausl positioned ^ ^ ^1 run function kaefigzone:v3zone_partikel
