# Eine 4x4-Quarzfläche wird immer erzeugt.
fill ~ ~ ~ ~3 ~ ~3 minecraft:quartz_block replace

# Objekte die per Konstruktionsblock kopiert werden, werden bei jedem Aufruf erneut gelöscht, damit sie nicht sich rasant vervielfältigen.
execute if entity @s[tag=!EtiKonG.4Spiegel] if score VarKonG.4Laenge PZKonG.4Wert >= VarKonG.4Haelfte PZKonG.4Wert run kill @e[type=!minecraft:player,tag=!EtiKonG.4Geruest,dx=3,dy=47,dz=3]
execute if score VarKonG.4Breite PZKonG.4Wert >= VarKonG.4Haelfte PZKonG.4Wert run kill @e[type=!minecraft:player,tag=!EtiKonG.4Geruest,dx=3,dy=47,dz=3]

# Wenn sich diese Funktion im ersten Quadranten aufhält, wird der Boden aus blauer Keramik erzeugt.
execute if score VarKonG.4Breite PZKonG.4Wert < VarKonG.4Haelfte PZKonG.4Wert if score VarKonG.4Laenge PZKonG.4Wert < VarKonG.4Haelfte PZKonG.4Wert run fill ~ ~ ~ ~3 ~ ~3 minecraft:blue_terracotta replace

# Immer wenn sich die Funktion in der Diagonalen befindet wird ein einzelner gelber Block gesetzt.
execute if score VarKonG.4Breite PZKonG.4Wert = VarKonG.4Laenge PZKonG.4Wert if score VarKonG.4Breite PZKonG.4Wert < VarKonG.4Haelfte PZKonG.4Wert run setblock ~ ~ ~ minecraft:yellow_terracotta replace

# Wenn sich die Funktion in der Mitte befindet wird eine Partikelwolke erzeugt, die die Mitte markiert.
execute if score VarKonG.4Breite PZKonG.4Wert = VarKonG.4Haelfte PZKonG.4Wert if score VarKonG.4Laenge PZKonG.4Wert = VarKonG.4Haelfte PZKonG.4Wert run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:1,Tags:["EtiKonG.4Alle","EtiKonG.4Mitte"]}

# Die Längen-Variable wird um vier erhöht.
scoreboard players add VarKonG.4Laenge PZKonG.4Wert 4

# Falls ein Mittelpunkt eingestellt ist, wird eine zusätzliche blaue Schicht gesetzt.
execute if entity @s[tag=EtiKonG.4Mittelpunkt] if score VarKonG.4Breite PZKonG.4Wert = VarKonG.4Haelfte PZKonG.4Wert if score VarKonG.4Laenge PZKonG.4Wert <= VarKonG.4Haelfte PZKonG.4Wert run fill ~ ~ ~ ~ ~ ~4 minecraft:blue_terracotta replace

# Ebenso wird eine zusätzliche Quarzschicht in X-Breite gesetzt.
execute if entity @s[tag=EtiKonG.4Mittelpunkt] run scoreboard players add VarKonG.4Breite PZKonG.4Wert 4
execute if score @s[tag=EtiKonG.4Mittelpunkt] PZKonG.4Wert = VarKonG.4Breite PZKonG.4Wert run fill ~4 ~ ~ ~4 ~ ~4 minecraft:quartz_block replace
execute if entity @s[tag=EtiKonG.4Mittelpunkt] run scoreboard players remove VarKonG.4Breite PZKonG.4Wert 4

# Ebenfalls auch in Z-Breite.
execute if score @s[tag=EtiKonG.4Mittelpunkt] PZKonG.4Wert = VarKonG.4Laenge PZKonG.4Wert run fill ~ ~ ~4 ~4 ~ ~4 minecraft:quartz_block replace

# Wenn die Längen-Variable kleiner als der Maximalwert ist, wird diese Funktion um vier Blöcke in Z-Richtung nochmal aufgerufen.
execute if score VarKonG.4Laenge PZKonG.4Wert < @s PZKonG.4Wert positioned ~ ~ ~4 run function konstruktionsgeruest:v4geruest_laenge
