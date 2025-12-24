# Die Längen-Variable wird um eins erhöht.
scoreboard players add VarLaUIr.2LaengePosition PZLaUIr.2Gross 1

# Ein Quarz-Bereich wird platziert.
fill ~ ~ ~ ~-2 ~3 ~-2 minecraft:quartz_block replace

# Ein Markierer wird erzeugt, damit der Irrgarten beim Ausschalten komplett entfernt werden kann.
summon minecraft:marker ~ ~ ~ {Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Gang"]}

# Wenn diese Funktion sich am Anfang oder am Ende des Irrgartens befindet, wird ein Loch in die Wand gesetzt.
execute if score VarLaUIr.2LaengePosition PZLaUIr.2Gross = VarLaUIr.2Laenge PZLaUIr.2Gross if score VarLaUIr.2BreitePosition PZLaUIr.2Gross = VarLaUIr.2Breite PZLaUIr.2Gross run fill ~-2 ~1 ~-1 ~-2 ~2 ~-1 minecraft:air replace
execute if score VarLaUIr.2LaengePosition PZLaUIr.2Gross matches 1 if score VarLaUIr.2BreitePosition PZLaUIr.2Gross matches 1 run fill ~ ~1 ~-1 ~-1 ~2 ~-1 minecraft:air replace

# Nur wenn der Wert der Längen-Variable kleiner als der eingestellten Längen-Wert ist, wird die Längen-Funktion selbst um zwei Meter versetzt aufgerufen.
execute if score VarLaUIr.2LaengePosition PZLaUIr.2Gross < VarLaUIr.2Laenge PZLaUIr.2Gross positioned ~ ~ ~-2 run function labyrinth-_und_irrgartengenerator:v2erstellen_laenge
