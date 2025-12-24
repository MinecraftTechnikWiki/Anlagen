# Eine 4x4-Quarzfläche wird immer erzeugt.
fill ~ ~ ~ ~3 ~ ~3 minecraft:quartz_block replace

# Objekte die per Konstruktionsblock kopiert werden, werden bei jedem Aufruf erneut gelöscht, damit sie nicht sich rasant vervielfältigen.
execute if entity @s[tag=!EtiKonG.3Spiegel] if score VarKonG.3Laenge PZKonG.3Wert >= VarKonG.3Haelfte PZKonG.3Wert run kill @e[type=!minecraft:player,tag=!EtiKonG.3Geruest,dx=3,dy=47,dz=3]
execute if score VarKonG.3Breite PZKonG.3Wert >= VarKonG.3Haelfte PZKonG.3Wert run kill @e[type=!minecraft:player,tag=!EtiKonG.3Geruest,dx=3,dy=47,dz=3]

# Nur wenn sich diese Funktion im ersten Quadranten aufhält oder auch im zweiten, wenn es eine Spiegelung geben soll, wird der Boden mit blauer Keramik ausgestattet.
execute if entity @s[tag=EtiKonG.3Spiegel] if score VarKonG.3Breite PZKonG.3Wert < VarKonG.3Haelfte PZKonG.3Wert run fill ~ ~ ~ ~3 ~ ~3 minecraft:blue_terracotta replace
execute if entity @s[tag=!EtiKonG.3Spiegel] if score VarKonG.3Breite PZKonG.3Wert < VarKonG.3Haelfte PZKonG.3Wert if score VarKonG.3Laenge PZKonG.3Wert < VarKonG.3Haelfte PZKonG.3Wert run fill ~ ~ ~ ~3 ~ ~3 minecraft:blue_terracotta replace

# Nur, wenn sowohl die Breiten- wie auch die Längen-Variable den Wert der Hälfte besitzt, befindet sich die Funktion in der Mitte und dann wird eine Partikelwolke erzeugt, über die später die Position der Mitte aufgerufen werden kann.
execute if score VarKonG.3Breite PZKonG.3Wert = VarKonG.3Haelfte PZKonG.3Wert if score VarKonG.3Laenge PZKonG.3Wert = VarKonG.3Haelfte PZKonG.3Wert run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:1,Tags:["EtiKonG.3Alle","EtiKonG.3Mitte"]}

# Die Längen-Variable wird um vier erhöht und nur wenn sie kleiner als der Maximalwert ist, wird diese Funktion um vier Blöcke in Z-Richtung erneut aufgerufen.
scoreboard players add VarKonG.3Laenge PZKonG.3Wert 4
execute if score VarKonG.3Laenge PZKonG.3Wert < @s PZKonG.3Wert positioned ~ ~ ~4 run function konstruktionsgeruest:v3geruest_laenge
