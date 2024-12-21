# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigLaUIr.1Ausloeser:true}] run tag @s add EtiLaUIr.1Ausgewaehlt

# Wenn der Spieler den Rüstungsständer gerade in diesem Moment ausgewählt hat, wird sein Wert gesetzt, damit er die Auslöser-Funktion im gleichen Moment auslöst.
scoreboard players set @a[tag=EtiLaUIr.1Ausgewaehlt,tag=!EtiLaUIr.1Auswahl] PZLaUIr.1Gross -99

# Wenn der Spieler den Rüstungsständer ausgewählt hat und irgend einen Wert außer null besitzt wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiLaUIr.1Ausgewaehlt] unless entity @s[scores={PZLaUIr.1Gross=0}] run function labyrinth-_und_irrgartengenerator:v1ausloeser

# Das Auswahl-Etikett wird vergeben oder entfernt, je nach dem ob der Spieler den Rüstungsständer gerade aus- oder abgewählt hat.
tag @a[tag=EtiLaUIr.1Ausgewaehlt,tag=!EtiLaUIr.1Auswahl] add EtiLaUIr.1Auswahl
tag @a[tag=!EtiLaUIr.1Ausgewaehlt,tag=EtiLaUIr.1Auswahl] remove EtiLaUIr.1Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLaUIr.1Ausgewaehlt] remove EtiLaUIr.1Ausgewaehlt

# Wenn der Rüstungsständer platziert wurde, wird die Erstellen-Funktion aufgerufen um weitere Einstellungen vorzunehmen.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.1Erstellen] at @s run function labyrinth-_und_irrgartengenerator:v1erstellen

# Der platzierte Rüstungsständer ruft von sich aus die Generieren-Funktion auf, um die Wände des Labyrinths zu generieren.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.1Generieren] at @s run function labyrinth-_und_irrgartengenerator:v1generieren
