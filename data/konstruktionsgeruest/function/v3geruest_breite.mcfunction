# Die Längen-Variable wird auf null gesetzt und anschließend in der Längen-Funktion verwendet.
scoreboard players set VarKonG.3Laenge PZKonG.3Wert 0
function konstruktionsgeruest:v3geruest_laenge

# Die Breiten-Variable wird um vier erhöht und solange der Wert kleiner als der Maximalwert ist, ruft sich diese Funktion selbst um vier Blöcke in X-Richtung versetzt erneut auf.
scoreboard players add VarKonG.3Breite PZKonG.3Wert 4
execute if score VarKonG.3Breite PZKonG.3Wert < @s PZKonG.3Wert positioned ~4 ~ ~ run function konstruktionsgeruest:v3geruest_breite
