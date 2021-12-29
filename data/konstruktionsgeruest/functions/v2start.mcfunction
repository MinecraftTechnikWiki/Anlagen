# Ein Punkte-Ziel wird erstellt, dass für das Hochzählen der Ticks verwendet wird.
scoreboard objectives add PZKonG.2Wert dummy ["Konstruktionsgerüst.2: ",{"text":"Wert der Variablen","bold":true}]

# Spieler im Umkreis von 15 Blöcken erhalten drei Rüstungsständer. Mit diesen lassen sich Konstruktionsgerüste platzieren und entfernen.
give @a[distance=..15] minecraft:armor_stand{EigKonG.2Alle:true,EigKonG.2Geruest:true,display:{Name:'{"text":"Konstruktionsgerüst","color":"green","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'] },EntityTag:{Small:true,NoGravity:true,Invisible:true,Tags:["EtiKonG.2Alle","EtiKonG.2Geruest"]} } 16

give @a[distance=..15] minecraft:armor_stand{EigKonG.2Alle:true,EigKonG.2Geruest:true,display:{Name:'{"text":"Konstruktionsgerüst (Spiegel)","color":"green","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Konstruktionsgerüst"','"zu erstellen."'] },EntityTag:{Small:true,NoGravity:true,Invisible:true,Tags:["EtiKonG.2Alle","EtiKonG.2Geruest","EtiKonG.2Spiegel"]} } 16

give @a[distance=..15] minecraft:armor_stand{EigKonG.2Alle:true,display:{Name:'{"text":"Konstruktionsgerüst entfernen","color":"red","bold":true}',Lore:['"Platziere den Rüstungsständer"','"an einem Konstruktionsgerüstes"','"um es zu entfernen."'] },EntityTag:{Small:true,NoGravity:true,Invisible:true,Tags:["EtiKonG.2Alle","EtiKonG.2Entfernen"]} } 16
