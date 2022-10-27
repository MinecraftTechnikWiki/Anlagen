# Der Wert des Zählers wird auf 15 gesetzt.
scoreboard players set VarManSV.1Zaehler PZManSV.1Wert 15

# Die Anzahl der Spieler wird in zwei Variablen gespeichert und dann verrechnet.
execute store result score VarManSV.1Uebrig PZManSV.1Wert run scoreboard players operation VarManSV.1Aufteilung PZManSV.1Wert = @s PZManSV.1Wert
scoreboard players operation VarManSV.1Aufteilung PZManSV.1Wert /= KonstManSV.1ZWEI PZManSV.1Wert
scoreboard players operation VarManSV.1Uebrig PZManSV.1Wert %= KonstManSV.1ZWEI PZManSV.1Wert

# Alle Spieler auf der Plattform bekommen eine Nummer für eine zufällige Reihenfolge.
scoreboard players set VarManSV.1Reihenfolge PZManSV.1Wert 0
execute as @a[tag=EtiManSV.1AufPlattform,sort=random] store result score @s PZManSV.1Wert run scoreboard players add VarManSV.1Reihenfolge PZManSV.1Wert 1

# Grundsätzlich werden alle Spieler in die erste Mannschaft gesteckt um anschließend die Hälfte davon in die zweite Mannschaft zu verschieben.
team join TMManSV.1Team1 @a[tag=EtiManSV.1AufPlattform]
execute as @a[team=TMManSV.1Team1] if score @s PZManSV.1Wert > VarManSV.1Aufteilung PZManSV.1Wert run team join TMManSV.1Team2 @s

# Falls die Anzahl der Spieler ungerade ist, wird die Übrig-Funktion geladen.
execute if score VarManSV.1Uebrig PZManSV.1Wert matches 1 run function mannschaftsverteiler:v1uebrig

# Spieler in den beiden Teams erhalten im Kopfslot einen farbenen Helm mit der Mannschaftsfarbe.
item replace entity @a[team=TMManSV.1Team1] armor.head with minecraft:leather_helmet{EigManSV.1Alle:true,display:{color:16711680},Enchantments:[{id:"binding_curse",lvl:1s}]}
item replace entity @a[team=TMManSV.1Team2] armor.head with minecraft:leather_helmet{EigManSV.1Alle:true,display:{color:255},Enchantments:[{id:"binding_curse",lvl:1s}]}

# Die Spieler erhalten in ihrer Farbe eine Titelnachricht.
title @a[team=TMManSV.1Team1] title ["",{"text":"Mannschaft 1!","color":"red","bold":true}]
title @a[team=TMManSV.1Team2] title ["",{"text":"Mannschaft 2!","color":"blue","bold":true}]

# Alle Spieler werden auf der Plattform verteilt.
spreadplayers ~ ~ 2 4 true @a[tag=EtiManSV.1AufPlattform]
