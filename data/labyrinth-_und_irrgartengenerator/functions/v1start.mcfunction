# Ein Punkte-Ziel wird angelegt, dass als Auslöser arbeitet um die Optionen der Nachrichten anzuzeigen.
scoreboard objectives add PZLaUIr.1Gross trigger ["Labyrinth- und Irrgartengenerator.1: ",{"text":"Größe des Labyrinths","bold":true}]

# Zwei Variablen werden gesetzt.
scoreboard players set VarLaUIr.1Quadrat PZLaUIr.1Gross 4
scoreboard players set VarLaUIr.1Groesse PZLaUIr.1Gross 16

# Allen Spielern in Umkreis der Befehlsquelle von bis zu 15 Metern wird ein Rüstungsständer mit dem man Labyrinthe generieren lassen kann gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:command_block"}],Invisible:true,NoGravity:true,Small:true,Tags:["EtiLaUIr.1Alle","EtiLaUIr.1Entfernen","EtiLaUIr.1Generieren","EtiLaUIr.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um den Irrgarten"','"zu erstellen."'],minecraft:custom_name='{"text":"Labyrinth erstellen","bold":true}',minecraft:custom_data={EigLaUIr.1Alle:true,EigLaUIr.1Ausloeser:true}]
