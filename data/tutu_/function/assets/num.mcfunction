# special float values (num.inff, num.-inff, and num.nanf) for testing purposes ;)
scoreboard objectives add f1aa198f-228f-4840-b829-916e77245908 dummy
execute store success score q f1aa198f-228f-4840-b829-916e77245908 run forceload query 0 0
forceload add 0 0
summon text_display 0. 0. 0. {UUID:[I;-240510577,579815488,-1205235346,1998870792],transformation:[1e39,0,0,1e39,0,0,0,-1e39,0,0,0,0,0,0,0,0]}
data modify storage tutu_: num.inff set from entity f1aa198f-228f-4840-b829-916e77245908 transformation.translation[0]
data modify storage tutu_: num.-inff set from entity f1aa198f-228f-4840-b829-916e77245908 transformation.translation[1]
data modify storage tutu_: num.nanf set from entity f1aa198f-228f-4840-b829-916e77245908 transformation.translation[2]
kill f1aa198f-228f-4840-b829-916e77245908
execute if score q f1aa198f-228f-4840-b829-916e77245908 matches 0 run forceload remove 0 0
scoreboard objectives remove f1aa198f-228f-4840-b829-916e77245908