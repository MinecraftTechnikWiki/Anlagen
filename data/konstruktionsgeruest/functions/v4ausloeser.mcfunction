# Wenn die Option für die Ticks angeklickt wurde, wird eine Variable entsprechend hoch oder runter gesetzt.
execute if entity @s[scores={PZKonG.4Ausl=3}] run scoreboard players add VarKonG.4Ticks PZKonG.4Wert 1
execute if entity @s[scores={PZKonG.4Ausl=-3}] if score VarKonG.4Ticks PZKonG.4Wert matches 3.. run scoreboard players remove VarKonG.4Ticks PZKonG.4Wert 1

# Die Größe des Gerüst wird in Achter-Schritten angepasst.
scoreboard players add @s[scores={PZKonG.4Ausl=4,PZKonG.4Wert=..88}] PZKonG.4Wert 8
scoreboard players remove @s[scores={PZKonG.4Ausl=-4,PZKonG.4Wert=24..}] PZKonG.4Wert 8

# Wenn die Mittelpunkt-Option angeklickt wurde, erhält der Spieler das Etikett oder es wird entfernt.
tag @s[tag=!EtiKonG.4Mittelpunkt,scores={PZKonG.4Ausl=2}] add EtiKonG.4Mittelpunkt
tag @s[tag=EtiKonG.4Mittelpunkt,scores={PZKonG.4Ausl=-2}] remove EtiKonG.4Mittelpunkt

# Der Spieler erhält durch die Chat-Nachricht die Möglichkeit, die Ticks, die Größe und die Spiegelung festzulegen.
tellraw @s ["Konstruktionsgerüst.4:\n",{"text":"ticks = ","bold":true},{"text":"ticks + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Ticks + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set 3"} },"\n",{"text":"ticks = ","bold":true},{"text":"ticks - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Ticks - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set -3"} },"\n",{"text":"ticks == ","bold":true},{"score":{"name":"VarKonG.4Ticks","objective":"PZKonG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"groesse = ","bold":true},{"text":"groesse + 8","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Größe + 8"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set 4"} },"\n",{"text":"groesse = ","bold":true},{"text":"groesse - 8","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Größe - 8"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set -4"} },"\n",{"text":"groesse == ","bold":true},{"score":{"name":"@s","objective":"PZKonG.4Wert"},"color":"dark_purple","bold":true},"\n",{"text":"mittelpunkt = ","bold":true},{"text":"wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für wahr"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set 2"} },"\n",{"text":"mittelpunkt = ","bold":true},{"text":"falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für falsch"} },"clickEvent":{"action":"run_command","value":"/trigger PZKonG.4Ausl set -2"} } ]

# Je nach dem ob die Mittelpunkt-Option eingestellt wurde oder nicht, wird der entsprechende Wahrheitswert im Chat angezeigt.
tellraw @s[tag=EtiKonG.4Mittelpunkt] ["",{"text":"mittelpunkt == ","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @s[tag=!EtiKonG.4Mittelpunkt] ["",{"text":"mittelpunkt == ","bold":true},{"text":"falsch","color":"red","bold":true}]

# Der Spieler erhält erneut die Berechtigung und sein Wert wird zurückgesetzt.
scoreboard players enable @s PZKonG.4Ausl
scoreboard players set @s PZKonG.4Ausl 0
