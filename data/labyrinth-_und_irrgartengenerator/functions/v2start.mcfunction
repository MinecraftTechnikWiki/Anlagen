# Es wird ein Auslöser-Punkte-Ziel erstellt.
scoreboard objectives add PZLaUIr.2Gross trigger ["Labyrinth- und Irrgartengenerator.2: ",{"text":"Größe des Irrgartens","bold":true}]

# Variablen für Breite und Länge werden festgelegt.
scoreboard players set VarLaUIr.2Breite PZLaUIr.2Gross 4
scoreboard players set VarLaUIr.2Laenge PZLaUIr.2Gross 4

# Alle Spieler im Umkreis von 15 Metern erhalten einen Rüstungsständer mit dem man einen Irrgarten generieren lassen kann.
give @a[distance=..15] minecraft:armor_stand{EigLaUIr.2Alle:true,EigLaUIr.2Ausloeser:true,display:{Name:'{"text":"Irrgarten erstellen","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um den Irrgarten"','"zu erstellen."']},EntityTag:{Small:true,Invisible:true,NoGravity:true,Tags:["EtiLaUIr.2Alle","EtiLaUIr.2Generieren","EtiLaUIr.2Erstellen"],ArmorItems:[{},{},{},{id:"minecraft:command_block",Count:1b} ] } }
