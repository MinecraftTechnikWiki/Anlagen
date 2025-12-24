# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigLaUIr.p2Ausloeser:true}] run tag @s add EtiLaUIr.p2Ausgewaehlt

# Wenn der Spieler den Rüstungsständer gerade in diesem Moment ausgewählt hat, wird sein Wert gesetzt, damit er die Auslöser-Funktion im gleichen Moment auslöst.
scoreboard players set @a[tag=EtiLaUIr.p2Ausgewaehlt,tag=!EtiLaUIr.p2Auswahl] PZLaUIr.p2Gross -99

# Wenn der Spieler den Rüstungsständer ausgewählt hat und irgend einen Wert außer null besitzt wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiLaUIr.p2Ausgewaehlt] unless entity @s[scores={PZLaUIr.p2Gross=0}] run function labyrinth-_und_irrgartengenerator:vp2ausloeser

# Das Auswahl-Etikett wird vergeben oder entfernt, je nach dem ob der Spieler den Rüstungsständer gerade aus- oder abgewählt hat.
tag @a[tag=EtiLaUIr.p2Ausgewaehlt,tag=!EtiLaUIr.p2Auswahl] add EtiLaUIr.p2Auswahl
tag @a[tag=!EtiLaUIr.p2Ausgewaehlt,tag=EtiLaUIr.p2Auswahl] remove EtiLaUIr.p2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLaUIr.p2Ausgewaehlt] remove EtiLaUIr.p2Ausgewaehlt

# Wurde der Erstellen-Rüstungsständer paltziert, so wird von seiner zentrierten Position mittig die Erstellen-Funktion aufgerufen.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.p2Erstellen] at @s align xz positioned ~0.5 ~ ~0.5 run function labyrinth-_und_irrgartengenerator:vp2erstellen

# Der Rüstungsständer ruft von sich aus zentriert mittig die Generieren-Funktion auf.
execute as @e[type=minecraft:armor_stand,tag=EtiLaUIr.p2Generieren] at @s align xz positioned ~0.5 ~ ~0.5 run function labyrinth-_und_irrgartengenerator:vp2generieren
