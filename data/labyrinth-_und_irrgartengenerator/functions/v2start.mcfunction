# Es wird ein Auslöser-Punkte-Ziel erstellt.
scoreboard objectives add PZLaUIr.2Gross trigger ["Labyrinth- und Irrgartengenerator.2: ",{"text":"Größe des Irrgartens","bold":true}]

# Variablen für Breite und Länge werden festgelegt.
scoreboard players set VarLaUIr.2Breite PZLaUIr.2Gross 4
scoreboard players set VarLaUIr.2Laenge PZLaUIr.2Gross 4

# Alle Spieler im Umkreis von 15 Metern erhalten einen Rüstungsständer mit dem man einen Irrgarten generieren lassen kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:command_block"}],Invisible:true,NoGravity:true,Small:true,Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Generieren","EtiLaUIr.2Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um den Irrgarten"','"zu erstellen."'],minecraft:custom_name='{"text":"Irrgarten erstellen","bold":true}',minecraft:custom_data={EigLaUIr.2Alle:true,EigLaUIr.2Ausloeser:true}]
