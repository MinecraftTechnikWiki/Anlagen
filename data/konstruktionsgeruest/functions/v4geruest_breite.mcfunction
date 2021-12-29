# Die Längen-Variable wird auf null gesetzt und anschließend in der Längen-Funktion verwendet.
scoreboard players set VarKonG.4Laenge PZKonG.4Wert 0
function konstruktionsgeruest:v4geruest_laenge

# Die Breiten-Variable wird um vier erhöht und solange der Wert kleiner als der Maximalwert ist, ruft sich diese Funktion selbst um vier Blöcke in X-Richtung versetzt erneut auf.
scoreboard players add VarKonG.4Breite PZKonG.4Wert 4
execute if score VarKonG.4Breite PZKonG.4Wert < @s PZKonG.4Wert positioned ~4 ~ ~ run function konstruktionsgeruest:v4geruest_breite
