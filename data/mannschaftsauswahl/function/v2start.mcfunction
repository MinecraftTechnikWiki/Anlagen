# Es werden zwei Punkte-Ziele erstellt.
scoreboard objectives add PZManSA.2Ausl trigger ["Mannschaftsauswahl.2: ",{text:"Auslöser",bold:true}]
scoreboard objectives add PZManSA.2Wert dummy ["Mannschaftsauswahl.2: ",{text:"Wert",bold:true}]

# Die variable für die Anzahl der Mannschaften wird angelegt.
scoreboard players set VarManSA.2Mannschaften PZManSA.2Ausl 4

# Es werden vier Mannschaften erstellt.
team add TMManSA.2Team1 ["Mannschaftsauswahl.2: ",{"text":"Mannschaft1","color":"red","bold":true}]
team add TMManSA.2Team2 ["Mannschaftsauswahl.2: ",{"text":"Mannschaft2","color":"blue","bold":true}]
team add TMManSA.2Team3 ["Mannschaftsauswahl.2: ",{"text":"Mannschaft3","color":"green","bold":true}]
team add TMManSA.2Team4 ["Mannschaftsauswahl.2: ",{"text":"Mannschaft4","color":"yellow","bold":true}]

team modify TMManSA.2Team1 color red
team modify TMManSA.2Team2 color blue
team modify TMManSA.2Team3 color green
team modify TMManSA.2Team4 color yellow

team modify TMManSA.2Team1 friendlyFire false
team modify TMManSA.2Team2 friendlyFire false
team modify TMManSA.2Team3 friendlyFire false
team modify TMManSA.2Team4 friendlyFire false

# Alle Spieler im Umkreis von 15 Blöcken erhalten einen Stock, mit dem man die Mannschaftsauswahl einstellen kann.
give @a[distance=..15] minecraft:stick[minecraft:lore=["Wähle den Stock aus","um die Mannschafts-","Optionen anzeigen zu lassen."],minecraft:custom_name={text:"Mannschaftsoptionen",color:"dark_purple",bold:true},minecraft:custom_data={EigManSA.2Alle:true,EigManSA.2Stock:true},minecraft:enchantment_glint_override=true]

# Es wird ein Markierer erzeugt, der die Position der Plattform vorgibt.
summon minecraft:marker ~-10 ~ ~ {Tags:["EtiManSA.2Alle","EtiManSA.2Wartesaal"]}
execute at @e[type=minecraft:marker,tag=EtiManSA.2Wartesaal] run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:gray_concrete replace
