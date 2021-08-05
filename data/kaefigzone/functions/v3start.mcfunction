# Drei Punkte-Ziele werden erstellt.
scoreboard objectives add PZKaefZ.3Ausl trigger ["Käfigzone.3: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZKaefZ.3Groes dummy ["Käfigzone.3: ",{"text":"Zonen-Größe","bold":true}]
scoreboard objectives add PZKaefZ.3Zeit dummy ["Käfigzone.3: ",{"text":"Zeit der Gefangenschaft"}]

# Allen Spielern wird im Umkreis von 15 Blöcken der Wert für die Größe auf fünf gesetzt und die Variable für die Gefangeschaft definiert.
scoreboard players set @a[distance=..15] PZKaefZ.3Groes 5
scoreboard players set VarKaefZ.3Gefangen PZKaefZ.3Zeit 200

# Spielern im Umkreis von 15 Blöcken wird ein Rüstungsständer ins Inventar gelegt, mit dem man Kugel-Zonen platzieren kann.
give @a[distance=..15] minecraft:armor_stand{EigKaefZ.3Alle:true,display:{Name:'{"text":"Kugel-Zone","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Käfigzone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Kugel-Zone","color":"gold","bold":true}',Tags:["EtiKaefZ.3Alle","EtiKaefZ.3Zone","EtiKaefZ.3Kugel","EtiKaefZ.3Erstellen"] } }
