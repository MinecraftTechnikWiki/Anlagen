# Die Variable wird um eins erhöht, welche für die Nummerierung der Mitspieler-Rüstungsständer verwendet wird.
scoreboard players add VarBestLi.1Nummer PZBestLi.1Wert 1

# Der Mitspieler-Rüstungsständer erhält kurzzeitig ein Etikett, da der Textdarsteller sonst nicht weis wer gemeint ist. Danach werden die Daten in den Darsteller eingefügt, sodass dort der Name sowie die Nummer in einem JSON-Text gespeichert werden. Anschließend wird der JSON-Text in den Namen des Rüstungsständers gespeichert.
tag @s add EtiBestLi.1Selbst
data modify entity @e[type=minecraft:text_display,tag=EtiBestLi.1Text,limit=1] text set value '["",{"entity":"@e[tag=EtiBestLi.1Selbst,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"score":{"name":"VarBestLi.1Nummer","objective":"PZBestLi.1Wert"},"color":"gold","bold":true}]'
data modify entity @s CustomName set from entity @e[type=minecraft:text_display,tag=EtiBestLi.1Text,limit=1] text
tag @s remove EtiBestLi.1Selbst

# Der Mitspieler-Rüstungsständer soll in der Bestenliste mit einem zufälligen Wert erscheinen, dazu wird ihm ein zufälliger Wert zwischen 0 bis 99 gegeben.
execute store result score @s PZBestLi.1Wert run random value 0..99 bestenliste:v1zufall

# Das Etikett wird entfernt, sodass diese Funktion kein zweites mal aufgerufen wird.
tag @s remove EtiBestLi.1Name
