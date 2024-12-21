# Spieler die in dem Menü auf einen der Gegenstände geklickt haben, besitzen diese im eigenen Inventar. Genau diese werden aus dem Inventar gelöscht und so erhalten diese Spieler um die Güterlore einen Wert von eins. Falls man stattdessen mit Q den Gegenstand aus der Güterlore geworfen hat, wird der Drop gelöscht und der Spieler erhält ebenfalls den Wert eins, sofern er noch nichts anderes angeklickt hat.
execute as @a[distance=..5] store success score @s PZBeOFl.1Wert run clear @s *[minecraft:custom_data~{EigBeOFl.1Alle:true}]
execute as @a[distance=..5,scores={PZBeOFl.1Wert=0}] store success score @s PZBeOFl.1Wert run kill @e[distance=..5,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigBeOFl.1Alle:true} } } }]

# Alle Spieler, die irgendwas angeklickt haben, erhalten eine Nachricht.
tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["Benutzeroberfläche.1:"]

# Je nach dem welchen Gegenstand angeklickt hat, wird dies erkannt, in dem geprüft ob der Slot noch belegt ist und sich auch genau eine Einheit des Gegenstands dort befindet. In jeden Fall wo das nicht zutrifft, wird den Spielern die etwas angeklickt haben, eine zum Gegenstand passende Nachricht ausgegeben.
execute if entity @s[nbt=!{Items:[{Slot:11b,count:1}]}] run tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["",{"text":"Bücherregal","color":"dark_aqua","bold":true},{"text":" angeklickt","bold":true}]

execute if entity @s[nbt=!{Items:[{Slot:12b,count:1}]}] run tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["",{"text":"Truhe","color":"gold","bold":true},{"text":" angeklickt","bold":true}]

execute if entity @s[nbt=!{Items:[{Slot:13b,count:1}]}] run tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["",{"text":"Shulker-Kiste","color":"green","bold":true},{"text":" angeklickt","bold":true}]

execute if entity @s[nbt=!{Items:[{Slot:14b,count:1}]}] run tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["",{"text":"Bett","color":"red","bold":true},{"text":" angeklickt","bold":true}]

execute if entity @s[nbt=!{Items:[{Slot:15b,count:1}]}] run tellraw @a[distance=..5,scores={PZBeOFl.1Wert=1}] ["",{"text":"Rakete","color":"dark_purple","bold":true},{"text":" angeklickt","bold":true}]

# Damit die Güterlore ihr Menü wieder erhält, werden alle Gegenstände wieder hinzugefügt.
data merge entity @s {Items:[{Slot:11b,id:"minecraft:bookshelf",count:1,components:{"minecraft:custom_data":{EigBeOFl.1Alle:true},"minecraft:custom_name":'{"text":"Bücherregal","color":"dark_aqua","bold":true}'} },{Slot:12b,id:"minecraft:chest",count:1,components:{"minecraft:custom_data":{EigBeOFl.1Alle:true},"minecraft:custom_name":'{"text":"Truhe","color":"gold","bold":true}'} },{Slot:13b,id:"minecraft:lime_shulker_box",count:1,components:{"minecraft:custom_data":{EigBeOFl.1Alle:true},"minecraft:custom_name":'{"text":"Shulker-Kiste","color":"green","bold":true}'} },{Slot:14b,id:"minecraft:red_bed",count:1,components:{"minecraft:custom_data":{EigBeOFl.1Alle:true},"minecraft:custom_name":'{"text":"Bett","color":"red","bold":true}'} },{Slot:15b,id:"minecraft:firework_rocket",count:1,components:{"minecraft:custom_data":{EigBeOFl.1Alle:true},"minecraft:custom_name":'{"text":"Rakete","color":"dark_purple","bold":true}'} }]}
