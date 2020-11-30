# Der Breiten-Wert wird auf eins gesetzt.
scoreboard players set #VarLaUIr.p2BreitePosition PZLaUIr.p2Gross 1

# Die Breiten-Funktion wird aufgerufen
function labyrinth-_und_irrgartengenerator:vp2erstellen_breite

# Das Etikett wird entfernt
tag @s remove EtiLaUIr.p2Erstellen

# Der Rüstungsständer wird zentriert und mittig neu positioniert.
execute align xyz positioned ~0.5 ~ ~0.5 run teleport @s ~-1 ~1 ~-1
