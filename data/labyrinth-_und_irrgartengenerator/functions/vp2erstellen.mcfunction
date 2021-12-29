# Der Breiten-Wert wird auf null gesetzt und die Breiten-Funktion wird aufgerufen.
scoreboard players set VarLaUIr.p2BreitePosition PZLaUIr.p2Gross 0
function labyrinth-_und_irrgartengenerator:vp2erstellen_breite

# Das Etikett wird entfernt.
tag @s remove EtiLaUIr.p2Erstellen

# Der Rüstungsständer wird zentriert und mittig im 3x3-Bereich neu positioniert.
execute align xyz run teleport @s ~-1.5 ~1 ~-1.5 0 0
