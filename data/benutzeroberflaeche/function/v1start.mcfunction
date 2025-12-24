# Ein Punkte-Ziel für Werte wird erstellt.
scoreboard objectives add PZBeOFl.1Wert dummy ["Benutzeroberfläche.1: ",{text:"Werte",bold:true}]

# Eine Güterlore, die für die Benutzeroberfläche verwendet wird, wird erstellt.
summon minecraft:armor_stand ~ ~1 ~ {NoGravity:true,Small:true,Invisible:true,Marker:true,Tags:["EtiBeOFl.1Alle"],Passengers:[{id:"minecraft:chest_minecart",NoGravity:true,Invulnerable:true,CustomName:{text:"Benutzeroberfläche",color:"dark_purple",bold:true},Tags:["EtiBeOFl.1Alle","EtiBeOFl.1GUI"]}]}
