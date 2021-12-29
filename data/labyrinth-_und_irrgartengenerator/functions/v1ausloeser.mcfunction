# Wenn der Spieler den Auslöser der tellraw-Nachricht aktiviert hat, wird die Quadrat-Variable um eins erhöht oder verringert.
execute if entity @s[scores={PZLaUIr.1Gross=1}] if score VarLaUIr.1Quadrat PZLaUIr.1Gross matches ..31 run scoreboard players add VarLaUIr.1Quadrat PZLaUIr.1Gross 1
execute if entity @s[scores={PZLaUIr.1Gross=-1}] if score VarLaUIr.1Quadrat PZLaUIr.1Gross matches 4.. run scoreboard players remove VarLaUIr.1Quadrat PZLaUIr.1Gross 1

# Jedes mal wenn eine Schaltfläche angeklickt wurde, wird die Größen-Variablen mit dem Wert des Quadrates ausgestattet.
scoreboard players operation VarLaUIr.1Groesse PZLaUIr.1Gross = VarLaUIr.1Quadrat PZLaUIr.1Gross
scoreboard players operation VarLaUIr.1Groesse PZLaUIr.1Gross *= VarLaUIr.1Groesse PZLaUIr.1Gross

# Der Spieler erhält eine tellraw-Nachricht. In dieser kann man die Gräße des Labyrinths zwischen 3 und 32 einstellen.
tellraw @s ["Labyrinth- und Irrgartengenerator.1:\n",{"text":"quadrat = ","bold":true},{"text":"quadrat + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für das Quadrat + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZLaUIr.1Gross set 1"},"bold":true},"\n",{"text":"quadrat = ","bold":true},{"text":"quadrat - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für die Quadrat - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZLaUIr.1Gross set -1"},"bold":true},"\n",{"text":"quadrat == ","bold":true},{"score":{"name":"VarLaUIr.1Quadrat","objective":"PZLaUIr.1Gross"},"color":"dark_purple","bold":true},"\n",{"text":"groesse (","bold":true},{"text":"=quadrat * quadrat","color":"gray","bold":true},{"text":") == ","bold":true},{"score":{"name":"VarLaUIr.1Groesse","objective":"PZLaUIr.1Gross"},"color":"dark_purple","bold":true}]

# Wenn der Spieler den Auslöser aktiviert hat, erhält er erneut die Berechtigung des Auslösers und sein Wert wird auf null gesetzt.
scoreboard players enable @s PZLaUIr.1Gross
scoreboard players set @s PZLaUIr.1Gross 0
