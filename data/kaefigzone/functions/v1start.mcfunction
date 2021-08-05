# Ein Punkte-Ziel für die Zeit der Gefangenschaft wird erstellt.
scoreboard objectives add PZKaefZ.1Zeit dummy ["Käfigzone.1: ",{"text":"Zeit der Gefangenschaft"}]

# Es wird Spielern im Umkreis von 15 Blöcken jeweils ein Rüstungsständer für Kugel- und Kubus-Zonen gegeben.
give @a[distance=..15] minecraft:armor_stand{EigKaefZ.1Alle:true,display:{Name:'{"text":"Kugel-Käfigzone","color":"red","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Käfigzone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Kugel","color":"red","bold":true}',Tags:["EtiKaefZ.1Alle","EtiKaefZ.1Zone","EtiKaefZ.1Kugel"]} }
give @a[distance=..15] minecraft:armor_stand{EigKaefZ.1Alle:true,display:{Name:'{"text":"Kubus-Käfigzone","color":"red","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Käfigzone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"Kubus","color":"red","bold":true}',Tags:["EtiKaefZ.1Alle","EtiKaefZ.1Zone","EtiKaefZ.1Kubus"],Rotation:[0.0f,0.0f]} }
