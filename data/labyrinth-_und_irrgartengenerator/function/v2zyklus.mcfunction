# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigLaUIr.2Ausloeser:true}] run tag @s add EtiLaUIr.2Ausgewaehlt

# Wenn der Spieler den Rüstungsständer gerade in diesem Moment ausgewählt hat, wird sein Wert gesetzt, damit er die Auslöser-Funktion im gleichen Moment auslöst.
scoreboard players set @a[tag=EtiLaUIr.2Ausgewaehlt,tag=!EtiLaUIr.2Auswahl] PZLaUIr.2Gross -99

# Wenn der Spieler den Rüstungsständer ausgewählt hat und irgend einen Wert außer null besitzt wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiLaUIr.2Ausgewaehlt] unless entity @s[scores={PZLaUIr.2Gross=0}] run function labyrinth-_und_irrgartengenerator:v2ausloeser

# Das Auswahl-Etikett wird vergeben oder entfernt, je nach dem ob der Spieler den Rüstungsständer gerade aus- oder abgewählt hat.
tag @a[tag=EtiLaUIr.2Ausgewaehlt,tag=!EtiLaUIr.2Auswahl] add EtiLaUIr.2Auswahl
tag @a[tag=!EtiLaUIr.2Ausgewaehlt,tag=EtiLaUIr.2Auswahl] remove EtiLaUIr.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLaUIr.2Ausgewaehlt] remove EtiLaUIr.2Ausgewaehlt

# Wurde der Erstellen-Rüstungsständer paltziert, so wird von seiner zentrierten Position mittig die Erstellen-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.2Erstellen] at @s align xz positioned ~0.5 ~ ~0.5 run function labyrinth-_und_irrgartengenerator:v2erstellen

# Der Rüstungsständer ruft von sich aus zentriert mittig die Generieren-Funktion auf.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.2Generieren] at @s align xz positioned ~0.5 ~ ~0.5 run function labyrinth-_und_irrgartengenerator:v2generieren
