# Die Breiten-Variable wird um eins erhöht.
scoreboard players add #VarLaUIr.p2BreitePosition PZLaUIr.p2Gross 1

# Die Längen-Variable wird auf eins gesetzt und falls die Variable für die eingestellte Länge mindestens den Wert zwei hat, wird die Längen-Funktion aufgerufen. Ebenfalls wird geprüft ob die Breiten-Variable kleiner gleich der eingestellten Breite entspricht und nur dann wird die Breiten-Funktion um zwei Meter versetzt selbst aufgerufen.
scoreboard players set #VarLaUIr.p2LaengePosition PZLaUIr.p2Gross 1
execute if score #VarLaUIr.p2Laenge PZLaUIr.p2Gross matches 2.. run function labyrinth-_und_irrgartengenerator:vp2erstellen_laenge
execute if score #VarLaUIr.p2BreitePosition PZLaUIr.p2Gross <= #VarLaUIr.p2Breite PZLaUIr.p2Gross positioned ~-3 ~ ~ run function labyrinth-_und_irrgartengenerator:vp2erstellen_breite
