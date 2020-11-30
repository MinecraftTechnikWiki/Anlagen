# Es wird ein Auslöser-Punktestand-Ziel erstellt.
scoreboard objectives add PZLaUIr.p2Gross trigger ["Labyrinth- und Irrgartengenerator.erweitert.2: ",{"text":"Größe des Irrgartens","bold":true}]

# Variablen für Breite, Länge und Höhe werden festgelegt.
scoreboard players set #VarLaUIr.p2Breite PZLaUIr.p2Gross 2
scoreboard players set #VarLaUIr.p2Laenge PZLaUIr.p2Gross 2
scoreboard players set #VarLaUIr.p2Hoehe PZLaUIr.p2Gross 2

# Alle Spieler im Umkreis von 25 Metern erhalten einen Rüstungsständer mit dem man einen Irrgarten generieren lassen kann.
give @a[distance=..25] minecraft:armor_stand{EigLaUIr.p2Alle:true,display:{Name:'{"text":"Irrgarten erstellen","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um den Irrgarten"','"zu erstellen"']},EntityTag:{Small:true,Invisible:true,NoGravity:true,Tags:["EtiLaUIr.p2Alle","EtiLaUIr.p2Generieren","EtiLaUIr.p2Erstellen"],ArmorItems:[{},{},{},{id:"minecraft:command_block",Count:1b} ] } }
