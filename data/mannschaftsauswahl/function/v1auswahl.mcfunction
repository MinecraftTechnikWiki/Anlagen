# Der Wert vom Spieler wird in eine Variable gespeichert.
scoreboard players operation VarManSA.1Auswahl PZManSA.1Wert = @s PZManSA.1Wert

# Der Wert von dem ausgewählten Banner wird im Spieler-Punktestand abgespeichert.
execute store result score @s PZManSA.1Wert run data get entity @s SelectedItem.components.minecraft:custom_data."EigManSA.1Team"

# Falls das Banner weggeworfen wurde, wird es entfernt.
kill @e[distance=..5,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigManSA.1Alle:true} } } }]

# Die Anzahl der roten Banner wird ausgelesen und in eine Variable gespeichert. Wenn der Spieler mehr als ein Banner mit der selben Farbe hat, wird dies entfernt. Besitzt der Spieler keins, erhält er eins.
execute store result score VarManSA.1Banner PZManSA.1Wert run clear @s minecraft:red_banner[minecraft:custom_data~{EigManSA.1Alle:true}] 0
execute unless score VarManSA.1Banner PZManSA.1Wert matches 1..2 run clear @s minecraft:red_banner[minecraft:custom_data~{EigManSA.1Alle:true}]
item replace entity @s hotbar.8 with minecraft:red_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Rotes Team",color:"red",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.1Alle:true,EigManSA.1Team:1}]

# Die Anzahl der blauen Banner wird überprüft und gegebenfalls angepasst.
execute store result score VarManSA.1Banner PZManSA.1Wert run clear @s minecraft:blue_banner[minecraft:custom_data~{EigManSA.1Alle:true}] 0
execute unless score VarManSA.1Banner PZManSA.1Wert matches 1..2 run clear @s minecraft:blue_banner[minecraft:custom_data~{EigManSA.1Alle:true}]
item replace entity @s hotbar.7 with minecraft:blue_banner[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_name={text:"Blaues Team",color:"blue",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:enchantments"]},minecraft:custom_data={EigManSA.1Alle:true,EigManSA.1Team:2}]

# Falls der Spieler kein Banner bisher ausgewählt hat, und auch aktuell keins ausgewählt hat, dann braucht man nicht weiter zu prüfen und die Funktion bricht ab.
execute if score @s[scores={PZManSA.1Wert=0}] PZManSA.1Wert = VarManSA.1Auswahl PZManSA.1Wert run return 0

# Ansonsten wird das Banner im Kopfslot entfernt.
item replace entity @s[scores={PZManSA.1Wert=0}] armor.head with minecraft:air

# Wenn der Spieler kein Banner ausgewählt hat, wird die Funktion auch abgebrochen und der Spieler erhält eine Nachricht.
execute if entity @s[scores={PZManSA.1Wert=0}] run return run tellraw @s ["Mannschaftsauswahl.1:\n",{text:"Du hast die Mannschaft verlassen!",color:"gray",bold:true}]

# Wenn der Spieler das gleiche Banner wie bisher ausgewählt hat, dann braucht man nicht weiter zu prüfen und die Funktion bricht ab.
execute if score @s PZManSA.1Wert = VarManSA.1Auswahl PZManSA.1Wert run return 0

# Wenn der Spieler ein neues Banner ausgewählt hat, wird die Variable fürs runter Zählen hochgesetzt.
scoreboard players set VarManSA.1Beginnen PZManSA.1Wert 15

# Das in der Schnellleiste ausgewählte Banner wird auch in den Kopfslot kopiert, sodass es für alle Spieler sichtbar ist.
item replace entity @s armor.head from entity @s weapon.mainhand

# Abhängig welcher Mannschaft der Spieler beigetreten ist, bekommt er eine entsprechende Nachricht.
execute if entity @s[scores={PZManSA.1Wert=1}] run return run tellraw @s ["Mannschaftsauswahl.1:\n",{text:"Du bist der roten Mannschaft beigetreten!",color:"red",bold:true}]
tellraw @s ["Mannschaftsauswahl.1:\n",{text:"Du bist der blauen Mannschaft beigetreten!",color:"blue",bold:true}]
