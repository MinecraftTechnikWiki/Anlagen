# Wenn der Stock ausgewählt ist, erhält der jenige Spieler ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigBeScSt.1Stock:true}] run tag @s add EtiBeScSt.1Ausgewaehlt

# Wenn der Spieler gerade zum Slot mit dem Stock gewechselt hat, wird ihm ein Wert gegeben, sodass im Anschluss die Funktion geladen wird.
scoreboard players set @a[tag=EtiBeScSt.1Ausgewaehlt,tag=!EtiBeScSt.1Auswahl] PZBeScSt.1Ausl -99

# Hat der Spieler den Stock ausgewählt und nicht den Wert null, so wird durch ihn die Auslöser-Funktion gestartet.
execute as @a[tag=EtiBeScSt.1Ausgewaehlt] unless entity @s[scores={PZBeScSt.1Ausl=0}] run function benutzerschnittstelle:v1ausloeser

# Wenn der Spieler den Stock gerade ausgewählt hat oder ihn gerade nicht mehr auswählt bekommt er das Etikett oder es wird entfernt.
tag @a[tag=EtiBeScSt.1Ausgewaehlt,tag=!EtiBeScSt.1Auswahl] add EtiBeScSt.1Auswahl
tag @a[tag=!EtiBeScSt.1Ausgewaehlt,tag=EtiBeScSt.1Auswahl] remove EtiBeScSt.1Auswahl

# Das Etikett für die Auswahl des Stockes wird wieder entfernt.
tag @a[tag=EtiBeScSt.1Ausgewaehlt] remove EtiBeScSt.1Ausgewaehlt
