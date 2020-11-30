# Je nach dem ob das Tor geöffnet oder geschlossen werden soll, wird für diesen Rüstungsständer der Wert hoch oder runtergezählt.
scoreboard players remove @s[tag=!EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=1..}] PZTuTor.4Tor 1
scoreboard players add @s[tag=EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=..9}] PZTuTor.4Tor 1

# Wenn das Tor sich schließen soll, werden an den Positionen der Tor-Rüstungsständer fallende Blöcke erzeugt, die sich von der Mitte aus um 1.6 Blöcke weit entfernt befinden.
execute if entity @s[tag=!EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=9}] at @e[distance=..10,type=minecraft:armor_stand,tag=EtiTuTor.4TorPosition] facing entity @e[tag=EtiTuTor.4TorMitte,sort=nearest,limit=1] feet run summon minecraft:armor_stand ^ ^ ^-1.6 {Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4Tor","EtiTuTor.4TorBewegen"],Passengers:[{id:"minecraft:falling_block",NoGravity:true,Time:-2147483648,Tags:["EtiTuTor.4Alle","EtiTuTor.4Tor"],BlockState:{Name:"minecraft:diamond_block"} } ] }

# Wenn das Tor sich öffnen soll, werden fallende Blöcke auf Rüstungsständer an der Tor-Position erezugt.
execute if entity @s[tag=EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=1}] at @e[distance=..10,type=minecraft:armor_stand,tag=EtiTuTor.4TorPosition] run summon minecraft:armor_stand ~ ~ ~ {Invisible:true,NoGravity:true,Tags:["EtiTuTor.4Alle","EtiTuTor.4Tor","EtiTuTor.4TorBewegen"],Passengers:[{id:"minecraft:falling_block",NoGravity:true,Time:-2147483648,Tags:["EtiTuTor.4Alle","EtiTuTor.4Tor"],BlockState:{Name:"minecraft:diamond_block"} } ] }

# Wurde das Tor gerade verschlossen oder komplett geöffnet, werden die fallenden Blöcke entfernt.
execute if entity @s[tag=!EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=0}] run kill @e[distance=..5,tag=EtiTuTor.4Tor]
execute if entity @s[tag=EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=10}] run kill @e[distance=..5,tag=EtiTuTor.4Tor]

# Wenn das Tor verschlossen sein soll, werden Diamantblöcke erzeugt und wenn es offen sein soll, wird Luft platziert.
execute if entity @s[scores={PZTuTor.4Tor=0}] run fill ^-1 ^ ^ ^1 ^2 ^ minecraft:diamond_block replace
execute if entity @s[scores={PZTuTor.4Tor=1}] run fill ^-1 ^ ^ ^1 ^2 ^ minecraft:air replace

# Je nach dem ob das Tor sich öffnen oder schließen soll, werden die fallenden Blöcke nach außen oder nach innen bewegt.
execute if entity @s[tag=EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=1..9}] as @e[distance=..3,type=minecraft:armor_stand,tag=EtiTuTor.4Tor] at @s run teleport @s ^ ^ ^-0.2 facing entity @e[tag=EtiTuTor.4TorMitte,sort=nearest,limit=1] feet
execute if entity @s[tag=!EtiTuTor.4SpielerBeimTor,scores={PZTuTor.4Tor=1..9}] as @e[distance=..5,type=minecraft:armor_stand,tag=EtiTuTor.4Tor] at @s run teleport @s ^ ^ ^0.2 facing entity @e[tag=EtiTuTor.4TorMitte,sort=nearest,limit=1] feet
