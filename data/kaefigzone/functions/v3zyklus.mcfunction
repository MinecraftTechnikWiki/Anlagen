# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKaefZ.3Alle:true}] run tag @s add EtiKaefZ.3Zone

# Wenn der Spieler gerade den Rüstungsständer ausgewählt hat, wird sein Auslöser-Wert gesetzt, damit er die Funktion lädt.
scoreboard players set @a[tag=EtiKaefZ.3Zone,tag=!EtiKaefZ.3Auswahl] PZKaefZ.3Ausl -99

# Wenn der Spieler gerade erst die Auswahl getroffen hat, erhält er ein Etikett. Es wird entfernt sobald er den Rüstungsständer nicht mehr ausgewählt hat.
tag @a[tag=EtiKaefZ.3Zone,tag=!EtiKaefZ.3Auswahl] add EtiKaefZ.3Auswahl
tag @a[tag=!EtiKaefZ.3Zone,tag=EtiKaefZ.3Auswahl] remove EtiKaefZ.3Auswahl

# Wenn der Spieler den Rüstungsständer ausgewählt hat und einen Auslöser-Wert besitzt, der nicht null ist, so wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiKaefZ.3Zone] unless entity @s[scores={PZKaefZ.3Ausl=0}] run function kaefigzone:v3ausloeser

# Das Etikett wird entfernt.
tag @a[tag=EtiKaefZ.3Zone] remove EtiKaefZ.3Zone

# Jeder Zonen-Rüstungsständer lädt die Positions-Zonen-Funktion.
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.3Zone] at @s run function kaefigzone:v3position_zone

# Spieler die gefangen sind, wird über der Schnellleiste angezeigt, wie lange sie noch dort verweilen müssen.
execute as @a[tag=EtiKaefZ.3Gefangen,scores={PZKaefZ.3Zeit=0..}] run title @s actionbar ["",{"text":"Frei in ","color":"red","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.3Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks","color":"red","bold":true}]

# Spieler die flüchten wollen, werden in Richtung des Zonen-Zentrums teleportiert.
execute as @a[tag=EtiKaefZ.3Gefangen,tag=!EtiKaefZ.3InZone,scores={PZKaefZ.3Zeit=1..}] positioned as @s facing entity @e[type=minecraft:armor_stand,tag=EtiKaefZ.3Zone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^0.4

# Spieler die ihre Zeit abgesessen haben, erhalten, sobald sie die Zone verlassen eine Nachricht und das Etikett für die gefangenschaft wird entfernt.
tellraw @a[tag=EtiKaefZ.3Gefangen,tag=!EtiKaefZ.3InZone,scores={PZKaefZ.3Zeit=..0}] ["Käfigzone.3:\n",{"text":"Du bist nun frei, kehre nicht zur Zone zurück!","color":"green","bold":true} ]
tag @a[tag=EtiKaefZ.3Gefangen,tag=!EtiKaefZ.3InZone,scores={PZKaefZ.3Zeit=..0}] remove EtiKaefZ.3Gefangen

# Spieler die sich innerhalb der Zone aufhalten, bekommen den Wert um eins reduziert.
scoreboard players remove @a[tag=EtiKaefZ.3Gefangen,tag=EtiKaefZ.3InZone,scores={PZKaefZ.3Zeit=1..}] PZKaefZ.3Zeit 1

# Spielern wird das Etikett entfernt, sodass es nur solange vorhanden ist, wie sie auch innerhalb der Zone sind.
tag @a[tag=EtiKaefZ.3InZone] remove EtiKaefZ.3InZone
