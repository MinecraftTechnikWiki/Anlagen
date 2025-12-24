# Der Wert vom Spieler wird in eine Variable gespeichert.
scoreboard players operation VarManSA.2Auswahl PZManSA.2Wert = @s PZManSA.2Wert

# Der Wert von dem ausgewählten Banner wird im Spieler-Punktestand abgespeichert.
execute store result score @s PZManSA.2Wert run data get entity @s SelectedItem.components.minecraft:custom_data."EigManSA.2Team"

# Falls das Banner weggeworfen wurde, wird es entfernt.
kill @e[distance=..5,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigManSA.2Alle:true} } } }]

# Die Anzahl der roten Banner wird ausgelesen und in eine Variable gespeichert. Wenn der Spieler mehr als ein Banner mit der selben Farbe hat, wird dies entfernt. Besitzt der Spieler keins, erhält er eins.
execute store result score VarManSA.2Banner PZManSA.2Wert run clear @s minecraft:red_banner[minecraft:custom_data~{EigManSA.2Alle:true}] 0
execute unless score VarManSA.2Banner PZManSA.2Wert matches 1..2 run clear @s minecraft:red_banner[minecraft:custom_data~{EigManSA.2Alle:true}]
item replace entity @s hotbar.8 with minecraft:red_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Rote Mannschaft",color:"red",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.2Alle:true,EigManSA.2Team:1}]

# Die Anzahl der blauen Banner wird überprüft und gegebenfalls angepasst.
execute store result score VarManSA.2Banner PZManSA.2Wert run clear @s minecraft:blue_banner[minecraft:custom_data~{EigManSA.2Alle:true}] 0
execute unless score VarManSA.2Banner PZManSA.2Wert matches 1..2 run clear @s minecraft:blue_banner[minecraft:custom_data~{EigManSA.2Alle:true}]
item replace entity @s hotbar.7 with minecraft:blue_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Blaue Mannschaft",color:"blue",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.2Alle:true,EigManSA.2Team:2}]

# Die Anzahl der grünen Banner wird überprüft und gegebenfalls angepasst.
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. store result score VarManSA.2Banner PZManSA.2Wert run clear @s minecraft:green_banner[minecraft:custom_data~{EigManSA.2Alle:true}] 0
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. unless score VarManSA.2Banner PZManSA.2Wert matches 1..2 run clear @s minecraft:green_banner[minecraft:custom_data~{EigManSA.2Alle:true}]
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 3.. run item replace entity @s hotbar.6 with minecraft:green_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Grüne Mannschaft",color:"green",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.2Alle:true,EigManSA.2Team:3}]

# Die Anzahl der gelben Banner wird überprüft und gegebenfalls angepasst.
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 4.. store result score VarManSA.2Banner PZManSA.2Wert run clear @s minecraft:yellow_banner[minecraft:custom_data~{EigManSA.2Alle:true}] 0
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 4.. unless score VarManSA.2Banner PZManSA.2Wert matches 1..2 run clear @s minecraft:yellow_banner[minecraft:custom_data~{EigManSA.2Alle:true}]
execute if score VarManSA.2Mannschaften PZManSA.2Ausl matches 4.. run item replace entity @s hotbar.5 with minecraft:yellow_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Gelbe Mannschaft",color:"yellow",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.2Alle:true,EigManSA.2Team:4}]

# Falls der Spieler kein Banner bisher ausgewählt hat, und auch aktuell keins ausgewählt hat, dann braucht man nicht weiter zu prüfen und die Funktion bricht ab.
execute if score @s[scores={PZManSA.2Wert=0}] PZManSA.2Wert = VarManSA.2Auswahl PZManSA.2Wert run return 0

# Ansonsten wird das Banner im Kopfslot entfernt.
item replace entity @s[scores={PZManSA.2Wert=0}] armor.head with minecraft:air

# Wenn der Spieler kein Banner ausgewählt hat, wird die Funktion auch abgebrochen und der Spieler erhält eine Nachricht.
execute if entity @s[scores={PZManSA.2Wert=0}] run return run tellraw @s ["Mannschaftsauswahl.2:\n",{text:"Du hast die Mannschaft verlassen!",color:"gray",bold:true}]

# Wenn der Spieler das gleiche Banner wie bisher ausgewählt hat, dann braucht man nicht weiter zu prüfen und die Funktion bricht ab.
execute if score @s PZManSA.2Wert = VarManSA.2Auswahl PZManSA.2Wert run return 0

# Wenn der Spieler ein neues Banner ausgewählt hat, wird die Variable fürs runter Zählen hochgesetzt.
scoreboard players set VarManSA.2Beginnen PZManSA.2Wert 15

# Das in der Schnellleiste ausgewählte Banner wird auch in den Kopfslot kopiert, sodass es für alle Spieler sichtbar ist.
item replace entity @s armor.head from entity @s weapon.mainhand

# Abhängig welcher Mannschaft der Spieler beigetreten ist, bekommt er eine entsprechende Nachricht.
execute if entity @s[scores={PZManSA.2Wert=1}] run return run tellraw @s ["Mannschaftsauswahl.2:\n",{text:"Du bist der roten Mannschaft beigetreten!",color:"red",bold:true}]
execute if entity @s[scores={PZManSA.2Wert=2}] run return run tellraw @s ["Mannschaftsauswahl.2:\n",{text:"Du bist der blauen Mannschaft beigetreten!",color:"blue",bold:true}]
execute if entity @s[scores={PZManSA.2Wert=3}] run return run tellraw @s ["Mannschaftsauswahl.2:\n",{text:"Du bist der grünen Mannschaft beigetreten!",color:"green",bold:true}]
tellraw @s ["Mannschaftsauswahl.2:\n",{text:"Du bist der gelben Mannschaft beigetreten!",color:"yellow",bold:true}]
