# Wird ein Mitspieler in Form eines Rüstungsständers platziert, wird von diesem aus die Namen-Funktion gestartet.
execute as @e[type=minecraft:armor_stand,tag=EtiBestLi.1Mitspieler,tag=EtiBestLi.1Name] run function bestenliste:v1name

# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigBestLi.1Tafel:true}] run tag @s add EtiBestLi.1Ausgewaehlt

# Wenn der Spieler gerade zum Slot mit dem Rüstungsständer gewechselt hat, wird ihm ein Wert gegeben, sodass im Anschluss die Auslöser-Funktion geladen wird.
scoreboard players set @a[tag=EtiBestLi.1Ausgewaehlt,tag=!EtiBestLi.1Auswahl] PZBestLi.1Ausl -99

# Hat der Spieler den Stock ausgewählt und nicht den Wert null, so wird durch ihn die Auslöser-Funktion gestartet.
execute as @a[tag=EtiBestLi.1Ausgewaehlt] unless entity @s[scores={PZBestLi.1Ausl=0}] run function bestenliste:v1ausloeser

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihne gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
tag @a[tag=EtiBestLi.1Ausgewaehlt,tag=!EtiBestLi.1Auswahl] add EtiBestLi.1Auswahl
tag @a[tag=!EtiBestLi.1Ausgewaehlt,tag=EtiBestLi.1Auswahl] remove EtiBestLi.1Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
tag @a[tag=EtiBestLi.1Ausgewaehlt] remove EtiBestLi.1Ausgewaehlt

# Damit die Tafel-Funktion vom Tafel-Rüstungsständer alle 20 Ticks einmal ausgeführt wird, wird eine Variable hochgezählt.
scoreboard players add #VarBestLi.1Tick PZBestLi.1Ausl 1
execute if score #VarBestLi.1Tick PZBestLi.1Ausl matches 1..19 run return 0
scoreboard players set #VarBestLi.1Tick PZBestLi.1Ausl 0

execute as @e[type=minecraft:armor_stand,tag=EtiBestLi.1Tafel] at @s run function bestenliste:v1tafel
