# Wenn Spieler den Stock ausgewählt haben, wird ihnen das Etikett gegeben.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigManSA.2Stock:true}] run tag @s add EtiManSA.2Ausgewaehlt

# Wenn Spieler den Stock gerade erst ausgewählt haben, wird ihnen der Wert auf -99 gesetzt.
scoreboard players set @a[tag=EtiManSA.2Ausgewaehlt,tag=!EtiManSA.2Auswahl] PZManSA.2Ausl -99

# Wenn Spieler den Stock gerade auswählen, wird ihnen noch eine Nachricht geschickt.
execute as @a[tag=EtiManSA.2Ausgewaehlt] unless entity @s[scores={PZManSA.2Ausl=0}] run function mannschaftsauswahl:v2ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade den Stock ausgewählt hat, oder nicht.
tag @a[tag=EtiManSA.2Ausgewaehlt,tag=!EtiManSA.2Auswahl] add EtiManSA.2Auswahl
tag @a[tag=!EtiManSA.2Ausgewaehlt,tag=EtiManSA.2Auswahl] remove EtiManSA.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiManSA.2Ausgewaehlt] remove EtiManSA.2Ausgewaehlt

# Auf der Position des Markierers wird die Anzahl der Spieler auf der Plattform gezählt und in seinen Punktestand gespeichert. Ebenso erhalten alle Spieler ein Etikett.
execute as @n[type=minecraft:marker,tag=EtiManSA.2Wartesaal] at @s store result score VarManSA.2Wartende PZManSA.2Wert positioned ~-5 ~ ~-5 run tag @a[dx=9,dy=9,dz=9] add EtiManSA.2InWartesaal

# Alle Spieler die auf der Plattform sind, rufen die Auswahl-Funktion auf.
execute as @a[tag=EtiManSA.2InWartesaal] run function mannschaftsauswahl:v2auswahl

# Die Spieler auf der Plattform erhalten eine Nachricht über der Schnellleiste.
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 0 if score VarManSA.2Ausgewogen PZManSA.2Wert matches 0..1 run title @a[tag=EtiManSA.2InWartesaal] actionbar ["",{text:"Nicht alle Spieler sind in Mannschaften!",color:"red",bold:true}]
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 0 if score VarManSA.2Ausgewogen PZManSA.2Wert matches 2.. run title @a[tag=EtiManSA.2InWartesaal] actionbar ["",{text:"Die Anzahl der Mitglieder pro Mannschaft darf nur um ein Mitglied höher sein!",color:"red",bold:true}]
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 1 run title @a[tag=EtiManSA.2InWartesaal] actionbar ["",{score:{name:"VarManSA.2Beginnen",objective:"PZManSA.2Wert"},color:"dark_purple",bold:true}]

# Wenn der Zähler null erreicht hat, wird vom Markierer aus, die Mannschafts-Funktion ausgelöst.
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 1 if score VarManSA.2Beginnen PZManSA.2Wert matches ..0 as @n[type=minecraft:marker,tag=EtiManSA.2Wartesaal] at @s run function mannschaftsauswahl:v2mannschaft

# Wenn Spieler nicht mehr auf der Plattform sind, wird ihnen der Kopfslot geleert und sie fliegen aus der Mannschaft.
execute as @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..}] store success score @s PZManSA.2Wert run item replace entity @s[nbt={equipment:{head:{components:{"minecraft:custom_data":{EigManSA.2Alle:true} } } } }] armor.head with minecraft:air
item replace entity @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..}] hotbar.8 with minecraft:air
item replace entity @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..}] hotbar.7 with minecraft:air
item replace entity @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..}] hotbar.6 with minecraft:air
item replace entity @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..}] hotbar.5 with minecraft:air
team leave @a[tag=!EtiManSA.2InWartesaal,scores={PZManSA.2Wert=1..},team=!]

# Ebenso wird das Etikett entfernt.
tag @a[tag=EtiManSA.2InWartesaal] remove EtiManSA.2InWartesaal

# Jeden Sekunde werden einmal alle darunter liegenden Befehle ausgeführt. Beim Zurücksetzen wird der Wert des Markierers für den Zähler entweder auf 15 gesetzt oder um eins reduziert, wenn wartende Spieler vorhanden sind.
scoreboard players add #VarManSA.2Tick PZManSA.2Wert 1
execute if score #VarManSA.2Tick PZManSA.2Wert matches 1..19 run return 0
scoreboard players set #VarManSA.2Tick PZManSA.2Wert 0

# Wenn es keine Wartende Spieler gibt, wird die Funktion abgebrochen und die Variable wieder auf 15 hoch gesetzt.
execute if score VarManSA.2Wartende PZManSA.2Wert matches 0 run return run scoreboard players set VarManSA.2Beginnen PZManSA.2Wert 15

# Die Anzahl der Mitglieder pro Team wird ausgelesen und in Variablen gespeichert.
execute store result score VarManSA.2Team1 PZManSA.2Wert if entity @a[scores={PZManSA.2Wert=1}]
execute store result score VarManSA.2Team2 PZManSA.2Wert if entity @a[scores={PZManSA.2Wert=2}]
execute store result score VarManSA.2Team3 PZManSA.2Wert if entity @a[scores={PZManSA.2Wert=3}]
execute store result score VarManSA.2Team4 PZManSA.2Wert if entity @a[scores={PZManSA.2Wert=4}]

# Die Anzahl aller Spieler in Teams wird ausgerechnet.
scoreboard players operation VarManSA.2Teams PZManSA.2Wert = VarManSA.2Team1 PZManSA.2Wert
scoreboard players operation VarManSA.2Teams PZManSA.2Wert += VarManSA.2Team2 PZManSA.2Wert
scoreboard players operation VarManSA.2Teams PZManSA.2Wert += VarManSA.2Team3 PZManSA.2Wert
scoreboard players operation VarManSA.2Teams PZManSA.2Wert += VarManSA.2Team4 PZManSA.2Wert

# Die Anzahl der Mitgleider einer Mannschaft mit der geringsten Mitglieder-Anzahl wird ermittelt.
scoreboard players operation VarManSA.2Min PZManSA.2Wert = VarManSA.2Team1 PZManSA.2Wert
scoreboard players operation VarManSA.2Min PZManSA.2Wert < VarManSA.2Team2 PZManSA.2Wert
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. run scoreboard players operation VarManSA.2Min PZManSA.2Wert < VarManSA.2Team3 PZManSA.2Wert
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 4.. run scoreboard players operation VarManSA.2Min PZManSA.2Wert < VarManSA.2Team4 PZManSA.2Wert

# Die Anzahl der Mitglieder einer Mannschaft mit der höchsten Mitglieder-Anzahl wird ermittelt.
scoreboard players operation VarManSA.2Max PZManSA.2Wert = VarManSA.2Team1 PZManSA.2Wert
scoreboard players operation VarManSA.2Max PZManSA.2Wert > VarManSA.2Team2 PZManSA.2Wert
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. run scoreboard players operation VarManSA.2Max PZManSA.2Wert > VarManSA.2Team3 PZManSA.2Wert
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 4.. run scoreboard players operation VarManSA.2Max PZManSA.2Wert > VarManSA.2Team4 PZManSA.2Wert

# Um festzustellen ob die beiden Mannschaften fast gleich viele Mitgleider haben wird deren Differenz zwischen den Minimal und Maximalwert berechnet. 
scoreboard players operation VarManSA.2Ausgewogen PZManSA.2Wert = VarManSA.2Max PZManSA.2Wert
scoreboard players operation VarManSA.2Ausgewogen PZManSA.2Wert -= VarManSA.2Min PZManSA.2Wert

# Nur wenn die beiden Teams höchsten einen Unterschied von einem Mitglied haben, beginnt der Zähler.
scoreboard players set VarManSA.2Spielstart PZManSA.2Wert 0
execute if score VarManSA.2Ausgewogen PZManSA.2Wert matches 0..1 if score VarManSA.2Wartende PZManSA.2Wert = VarManSA.2Teams PZManSA.2Wert run scoreboard players set VarManSA.2Spielstart PZManSA.2Wert 1

# Wenn das Spiel starten kann, wird runter gezählt, ansonsten wird der Zähler wieder auf den Höchstwert gesetzt.
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 0 run scoreboard players set VarManSA.2Beginnen PZManSA.2Wert 15
execute if score VarManSA.2Spielstart PZManSA.2Wert matches 1 run scoreboard players remove VarManSA.2Beginnen PZManSA.2Wert 1
