# Der Breiten-Wert wird auf null gesetzt und in der aufgerufenen Breiten-Funktion verwendet.
scoreboard players set VarLaUIr.2BreitePosition PZLaUIr.2Gross 0
function labyrinth-_und_irrgartengenerator:v2erstellen_breite

# Das Etikett wird entfernt.
tag @s remove EtiLaUIr.2Erstellen

# Der Rüstungsständer wird zentriert mittig neu positioniert.
execute align xyz positioned ~0.5 ~ ~0.5 run teleport @s ~-1 ~1 ~-1 0 0
