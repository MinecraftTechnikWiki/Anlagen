# Es werden zwei Punkte-Ziele erstellt.
scoreboard objectives add PZManSV.2Ausl trigger ["Mannschaftsverteiler.2: ",{"text":"Auslöser","bold":true}]
scoreboard objectives add PZManSV.2Wert dummy ["Mannschaftsverteiler.2: ",{"text":"Wert","bold":true}]

# Eine Konstante mit dem Wert zwei und eine Variable für die Anzahl der Mannschaften.
scoreboard players set KonstManSV.2ZWEI PZManSV.2Wert 2
scoreboard players set VarManSV.2Mannschaften PZManSV.2Ausl 4

# Es werden vier Mannschaften erstellt.
team add TMManSV.2Team1 ["Mannschaftsverteiler.2: ",{"text":"Mannschaft1","color":"red","bold":true}]
team add TMManSV.2Team2 ["Mannschaftsverteiler.2: ",{"text":"Mannschaft2","color":"blue","bold":true}]
team add TMManSV.2Team3 ["Mannschaftsverteiler.2: ",{"text":"Mannschaft3","color":"green","bold":true}]
team add TMManSV.2Team4 ["Mannschaftsverteiler.2: ",{"text":"Mannschaft4","color":"yellow","bold":true}]

team modify TMManSV.2Team1 color red
team modify TMManSV.2Team2 color blue
team modify TMManSV.2Team3 color green
team modify TMManSV.2Team4 color yellow

team modify TMManSV.2Team1 friendlyFire false
team modify TMManSV.2Team2 friendlyFire false
team modify TMManSV.2Team3 friendlyFire false
team modify TMManSV.2Team4 friendlyFire false

# Alle Spieler im Umkreis von 15 Blöcken erhalten einen Stock, mit dem man den Mannschaftsverteiler einstellen kann.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um die Mannschafts-"','"Optionen anzeigen zu lassen."'],minecraft:custom_name='{"text":"Mannschaftsoptionen","color":"dark_purple","bold":true}',minecraft:custom_data={EigManSV.2Alle:true,EigManSV.2Stock:true},minecraft:enchantment_glint_override=true]

# Es wird ein Markierer erzeugt, der die Position der Plattform vorgibt.
summon minecraft:marker ~-10 ~ ~ {Tags:["EtiManSV.2Alle","EtiManSV.2Wartesaal"]}
execute at @e[type=minecraft:marker,tag=EtiManSV.2Wartesaal] run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:gray_concrete replace
