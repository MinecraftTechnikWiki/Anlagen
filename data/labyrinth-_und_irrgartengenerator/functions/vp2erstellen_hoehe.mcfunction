# Ein Quarz-Bereich wird platziert.
fill ~ ~ ~ ~-3 ~3 ~-3 minecraft:quartz_block replace

# Eine Partikelwolke wird erzeugt, damit der Irrgarten beim Ausschalten komplett entfernt werden kann.
summon minecraft:area_effect_cloud ~ ~ ~ {Duration:-1,Age:-2147483648,WaitTime:-2147483648,Particle:"minecraft:block minecraft:air",Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Gang"]}

# Die Längen-Variable wird um eins erhöht und nur wenn deren Wert kleiner gleich dem eingestellten Längen-Wert entspricht wird die Längen-Funktion selbst um zwei Meter versetzt aufgerufen.
scoreboard players add #VarLaUIr.p2HoehePosition PZLaUIr.p2Gross 1
execute if score #VarLaUIr.p2HoehePosition PZLaUIr.p2Gross <= #VarLaUIr.p2Hoehe PZLaUIr.p2Gross positioned ~ ~4 ~ run function labyrinth-_und_irrgartengenerator:vp2erstellen_hoehe
