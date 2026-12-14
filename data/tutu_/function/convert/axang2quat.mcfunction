#> convert unit axis-angle rotation n = {axis: [x, y, z], angle: w} to normalized quaternion rotation q = [qx, qy, qz, qw]
# conversion of an axis-angle rotation n = {axis: [x, y, z], angle: w} into a normalized quaternion q = [qx, qy, qz, qw] is:
# [qx = x*sin(0.008726646*w),
#  qy = y*sin(0.008726646*w),
#  qz = z*sin(0.008726646*w),
#  qw =   cos(0.008726646*w)]
# where 0.008726646 is (pi/180) * (1/2) to convert half angles from degrees to radians

# [qx, qy, qz, qw]
data modify storage tutu_: convert.axang2quat.out[0] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.axis[0]"},{"type":"minecraft:sin","input":{"type":"minecraft:mul","inputs":[0.008726646,{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.angle"}]}}]}
data modify storage tutu_: convert.axang2quat.out[1] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.axis[1]"},{"type":"minecraft:sin","input":{"type":"minecraft:mul","inputs":[0.008726646,{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.angle"}]}}]}
data modify storage tutu_: convert.axang2quat.out[2] set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.axis[2]"},{"type":"minecraft:sin","input":{"type":"minecraft:mul","inputs":[0.008726646,{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.angle"}]}}]}
data modify storage tutu_: convert.axang2quat.out[3] set compute default float {"type":"minecraft:cos","input":{"type":"minecraft:mul","inputs":[0.008726646,{"type":"minecraft:storage","storage":"tutu_:","path":"convert.axang2quat.in.angle"}]}}