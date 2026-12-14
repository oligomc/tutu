#> rotate vector v = [x, y, z] using unit quaternion q = [qx, qy, qz, qw] into vector v' = [x', y' z'] 
# input vector v sourced from tutu_: math.vecrot.in.vec
# input quaternion q sourced from tutu_: math.vecrot.in.quat
# output vector v' stored in tutu_: math.vecrot.out
# implementation adapted from https://gamedev.stackexchange.com/a/50545
# rotation of vector v = [x, y, z] into vector v' = [x', y', z'] by the unit quaternion q = [u, qw] where u = [qx, qy, qz] is: v' = 2(u*dot(u,v) + (qw*qw - 0.5)*v + qw*cross(u,v))
# more explicitly, v' =
# [x' = 2(dot(u,v)*qx + s*x + qw*(qy*z - qz*y)),
#  y' = 2(dot(u,v)*qy + s*y + qw*(qz*x - qx*z)),
#  z' = 2(dot(u,v)*qz + s*z + qw*(qx*y - qy*x))]
# where d = dot(u,v) and s = qw*qw - 0.5

# d = dot(u,v)
data modify storage tutu_: math.dot.in.a set from storage tutu_: math.vecrot.in.quat
data modify storage tutu_: math.dot.in.b set from storage tutu_: math.vecrot.in.vec
function tutu_:math/dot

# s = qw*qw - 0.5
data modify storage tutu_: math.vecrot.s set compute default float {type:add,inputs:[{type:mul,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.in.quat[3]"},{type:storage,storage:"tutu_:",path:"math.vecrot.in.quat[3]"}]},-0.5]}

# x' = 2*(d*qx + s*x + qw*(qy*z - qz*y))
data modify storage tutu_: math.vecrot.out[0] set compute default float tutu_:math/vecrot/rotx

# y' = 2*(d*qy + s*y + qw*(qz*x - qx*z))
data modify storage tutu_: math.vecrot.out[1] set compute default float tutu_:math/vecrot/roty

# z' = 2*(d*qz + s*z + qw*(qx*y - qy*x))
data modify storage tutu_: math.vecrot.out[2] set compute default float tutu_:math/vecrot/rotz