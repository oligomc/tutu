#> convert normalized quaternion rotation q = [qx, qy, qz, qw] to unit axis-angle rotation n = {axis: [x, y, z], angle: w} 
# conversion of a normalized quaternion q = [qx, qy, qz, qw] into axis-angle rotation n = {axis: [x, y, z], angle: w} is:
# n = {axis:  [x = qx / s, y = qy / s, z = qz / s],
#      angle: 114.59156036376953125*atan2(s,qw) - (360 if qw < 0, else 0)}
# where s is the normalization factor: sqrt(x^2 + y^2 + z^2), and 114.59156036376953 is 360/pi
# for s < 1e-8, a null rotation {axis:[1f,0f,0f],angle:0f} is returned

# init
data modify storage tutu_: convert.quat2axang.out set value {axis:[0f,0f,0f],angle:0f}

# s
data modify storage tutu_: convert.quat2axang.s set compute default float {type:"minecraft:length",inputs:[{type:"minecraft:storage",storage:"tutu_:",path:"convert.quat2axang.in[0]"},{type:"minecraft:storage",storage:"tutu_:",path:"convert.quat2axang.in[1]"},{type:"minecraft:storage",storage:"tutu_:",path:"convert.quat2axang.in[2]"}]}

# if s < 1e-8, break
execute if predicate {type:"minecraft:float_value_check",value:{type:"minecraft:storage",storage:"tutu_:",path:"convert.quat2axang.s"},test:{max:1e-8}} run return run data modify storage tutu:io out set from storage tutu_: convert.quat2axang.out

# axis = [x = qx / s, y = qy / s, z = qz / s],
data modify storage tutu_: convert.quat2axang.out.axis[0] set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.in[0]"},"right":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.s"}}
data modify storage tutu_: convert.quat2axang.out.axis[1] set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.in[1]"},"right":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.s"}}
data modify storage tutu_: convert.quat2axang.out.axis[2] set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.in[2]"},"right":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.s"}}

# angle = 114.59156036376953125*atan2(s,qw) - (360 if qw < 0, else 0)
data modify storage tutu_: math.atan2.in.b set from storage tutu_: convert.quat2axang.s
data modify storage tutu_: math.atan2.in.a set from storage tutu_: convert.quat2axang.in[3]
data modify storage tutu_: convert.quat2axang.out.angle set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[114.59156036376953,"tutu_:math/atan2"]},{"type":"minecraft:conditional","condition":{"type":"minecraft:float_value_check","value":{"type":"minecraft:storage","storage":"tutu_:","path":"convert.quat2axang.in[3]"},"test":{"min":0}},"on_true":0,"on_false":-360}]}