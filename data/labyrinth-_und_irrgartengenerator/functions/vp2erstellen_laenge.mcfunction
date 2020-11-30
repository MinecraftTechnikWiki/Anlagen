# Die Längen-Variable wird um eins erhöht.
scoreboard players add #VarLaUIr.p2LaengePosition PZLaUIr.p2Gross 1

# Die Höhen-Variable wird auf eins gesetzt und falls die Variable für die eingestellte Höhe mindestens den Wert zwei hat, wird die Höhen-Funktion aufgerufen. Ebenfalls wird geprüft ob die Längen-Variable kleiner gleich der eingestellten Länge ist. Nur dann wird die Längen-Funktion um zwei Meter versetzt selbst aufgerufen.
scoreboard players set #VarLaUIr.p2HoehePosition PZLaUIr.p2Gross 1
execute if score #VarLaUIr.p2Hoehe PZLaUIr.p2Gross matches 2.. run function labyrinth-_und_irrgartengenerator:vp2erstellen_hoehe
execute if score #VarLaUIr.p2LaengePosition PZLaUIr.p2Gross <= #VarLaUIr.p2Laenge PZLaUIr.p2Gross positioned ~ ~ ~-3 run function labyrinth-_und_irrgartengenerator:vp2erstellen_laenge
