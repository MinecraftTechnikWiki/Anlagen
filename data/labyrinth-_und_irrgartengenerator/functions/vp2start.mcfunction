# Es wird ein Auslöser-Punkte-Ziel erstellt.
scoreboard objectives add PZLaUIr.p2Gross trigger ["Labyrinth- und Irrgartengenerator.erweitert.2: ",{"text":"Größe des Irrgartens","bold":true}]

# Variablen für Breite, Länge und Höhe werden festgelegt.
scoreboard players set VarLaUIr.p2Breite PZLaUIr.p2Gross 4
scoreboard players set VarLaUIr.p2Laenge PZLaUIr.p2Gross 4
scoreboard players set VarLaUIr.p2Hoehe PZLaUIr.p2Gross 4

# Alle Spieler im Umkreis von 15 Metern erhalten einen Rüstungsständer mit dem man einen Irrgarten generieren lassen kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:command_block"}],Invisible:true,NoGravity:true,Small:true,Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Generieren","EtiLaUIr.p2Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um den Irrgarten"','"zu erstellen"'],minecraft:custom_name='{"text":"3D-Irrgarten erstellen","bold":true}',minecraft:custom_data={EigLaUIr.p2Alle:true,EigLaUIr.p2Ausloeser:true}]
