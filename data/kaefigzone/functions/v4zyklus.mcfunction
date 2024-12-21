# Wenn der Spieler den Rüstungsständer ausgewählt hat, erhält er ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKaefZ.4Alle:true}] run tag @s add EtiKaefZ.4Zone

# Wenn der Spieler gerade den Rüstungsständer ausgewählt hat, wird sein Auslöser-Wert gesetzt, damit er die Funktion lädt.
scoreboard players set @a[tag=EtiKaefZ.4Zone,tag=!EtiKaefZ.4Auswahl] PZKaefZ.4Ausl -99

# Wenn der Spieler gerade erst die Auswahl getroffen hat, erhält er ein Etikett. Es wird entfernt sobald er den Rüstungsständer nicht mehr ausgewählt hat.
tag @a[tag=EtiKaefZ.4Zone,tag=!EtiKaefZ.4Auswahl] add EtiKaefZ.4Auswahl
tag @a[tag=!EtiKaefZ.4Zone,tag=EtiKaefZ.4Auswahl] remove EtiKaefZ.4Auswahl

# Wenn der Spieler den Rüstungsständer ausgewählt hat und einen Auslöser-Wert besitzt, der nicht null ist, so wird die Auslöser-Funktion geladen.
execute as @a[tag=EtiKaefZ.4Zone] unless entity @s[scores={PZKaefZ.4Ausl=0}] run function kaefigzone:v4ausloeser

# Das Etikett wird entfernt.
tag @a[tag=EtiKaefZ.4Zone] remove EtiKaefZ.4Zone

# Jeder Zonen-Rüstungsständer lädt die Positions-Zonen-Funktion.
execute as @e[type=minecraft:armor_stand,tag=EtiKaefZ.4Zone] at @s run function kaefigzone:v4position_zone

# Gefangene erhalten über der Schnellleiste die Zeit eingeblendet wie lange sie noch sitzen müssen.
execute as @a[tag=EtiKaefZ.4Gefangen,scores={PZKaefZ.4Zeit=0..}] run title @s actionbar ["",{"text":"Frei in ","color":"red","bold":true},{"score":{"name":"@s","objective":"PZKaefZ.4Zeit"},"color":"dark_purple","bold":true},{"text":" Ticks","color":"red","bold":true}]

# Versucht ein Gefangener zu flüchten, so wird dieser in Richtung des Zonen-Zentrums teleportiert.
execute as @a[tag=EtiKaefZ.4Gefangen,tag=!EtiKaefZ.4InZone,scores={PZKaefZ.4Zeit=1..}] positioned as @s facing entity @e[type=minecraft:armor_stand,tag=EtiKaefZ.4Zone,sort=nearest,limit=1] eyes run teleport @s ^ ^ ^0.4

# Spieler die ihre Zeitabgesessen haben, erhalten nach dem verlassen der Zone eine Nachricht und das Etikett der Gefangenschaft wird entfernt.
tellraw @a[tag=EtiKaefZ.4Gefangen,tag=!EtiKaefZ.4InZone,scores={PZKaefZ.4Zeit=..0}] ["Käfigzone.4:\n",{"text":"Du bist nun frei, kehre nicht zur Zone zurück!","color":"green","bold":true} ]
tag @a[tag=EtiKaefZ.4Gefangen,tag=!EtiKaefZ.4InZone,scores={PZKaefZ.4Zeit=..0}] remove EtiKaefZ.4Gefangen

# Solange Gefangene innerhalb der Zone sind, wird ihre Zeit runtergezählt.
scoreboard players remove @a[tag=EtiKaefZ.4Gefangen,tag=EtiKaefZ.4InZone,scores={PZKaefZ.4Zeit=1..}] PZKaefZ.4Zeit 1

# Das Etikett wird entfernt, sodass nur die Spieler es pro Tick besitzen, die noch in der Zone sind.
tag @a[tag=EtiKaefZ.4InZone] remove EtiKaefZ.4InZone
