#> convert normalized quaternion rotation q = [qx, qy, qz, qw] to euler angle rotation a = [ax, ay, az] 
# the conversion of a normalized quaternion q = [qx, qy, qz, qw] into euler angles a = [ax, ay, az] over the axes yaw (z), pitch (y), roll (x) in the order z->y->x is:
# [x = 57.295780181884766*atan2(2*(qw*qx + qy*qz), 1 - 2*(qx*qx + qy*qy)),
#  y = 57.295780181884766*asin(2*(qw*qy - qx*qz))                        ,
#  z = 57.295780181884766*atan2(2*(qw*qz + qx*qy), 1 - 2*(qy*qy + qz*qz))] 
# where 57.295780181884766 is 180/pi

# x
data modify storage tutu_: math.atan2.in.b set compute default float {type:mul,inputs:[2,{type:add,inputs:[{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[3]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[0]"}]},{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[2]"}]}]}]}
data modify storage tutu_: math.atan2.in.a set compute default float {type:sub,left:1,right:{type:mul,inputs:[2,{type:add,inputs:[{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[0]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[0]"}]},{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"}]}]}]}}
data modify storage tutu_: convert.quat2ang.out[0] set compute default float {type:"minecraft:mul",inputs:[57.295780181884766,"tutu_:math/atan2"]}

# y
data modify storage tutu_: math.asin.in set compute default float {type:mul,inputs:[2,{type:sub,left:{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[3]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"}]},right:{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[0]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[2]"}]}}]}
data modify storage tutu_: convert.quat2ang.out[1] set compute default float {type:"minecraft:mul",inputs:[57.295780181884766,"tutu_:math/asin"]}

# z
data modify storage tutu_: math.atan2.in.b set compute default float {type:mul,inputs:[2,{type:add,inputs:[{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[3]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[2]"}]},{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[0]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"}]}]}]}
data modify storage tutu_: math.atan2.in.a set compute default float {type:sub,left:1,right:{type:mul,inputs:[2,{type:add,inputs:[{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[1]"}]},{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[2]"},{type:storage,storage:"tutu_:",path:"convert.quat2ang.in[2]"}]}]}]}}
data modify storage tutu_: convert.quat2ang.out[2] set compute default float {type:"minecraft:mul",inputs:[57.295780181884766,"tutu_:math/atan2"]}