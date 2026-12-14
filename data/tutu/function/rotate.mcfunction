#> calculate affine transformation f(x) = A*x + t after unit quaternion rotation q = [qx, qy, qz, qw] about origin p = [px, py, pz] 
# input affine transformation A sourced from tutu:io in.transformation
# input unit quaternion rotation r sourced from tutu:io in.rotation
# input origin p sourced from tutu:io in.origin
# output transformation stored in tutu:io out
# implementation adapted from https://gamedev.stackexchange.com/a/19307
# applying isometric transformation using quaternion q about origin point p to transformation f(x) = R_r*s*R_l + t becomes: f'(x) = R_r*s*R_l'*(t-p) + p
# where R_r is the right rotation quaternion, s is the scalar matrix, R_l' is the quaternion product of the left rotation and new rotation R_l*q, p is the origin, and t is the translation

# init
data modify storage tutu_: rotate.in set value {origin:[0f,0f,0f],rotation:[0f,0f,0f,1f],transformation:{right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}
data modify storage tutu_: rotate.in merge from storage tutu:io in
data modify storage tutu_: rotate.out set from storage tutu_: rotate.in.transformation

# temp vector v = t - o
data modify storage tutu_: math.vecrot.in.vec[0] set compute default float {type:sub,left:{type:storage,storage:"tutu_:",path:"rotate.in.transformation.translation[0]"},right:{type:storage,storage:"tutu_:",path:"rotate.in.origin[0]"}}
data modify storage tutu_: math.vecrot.in.vec[1] set compute default float {type:sub,left:{type:storage,storage:"tutu_:",path:"rotate.in.transformation.translation[1]"},right:{type:storage,storage:"tutu_:",path:"rotate.in.origin[1]"}}
data modify storage tutu_: math.vecrot.in.vec[2] set compute default float {type:sub,left:{type:storage,storage:"tutu_:",path:"rotate.in.transformation.translation[2]"},right:{type:storage,storage:"tutu_:",path:"rotate.in.origin[2]"}}

# rotate v by q
data modify storage tutu_: math.vecrot.in.quat set from storage tutu_: rotate.in.rotation
function tutu_:math/vecrot

# v + o
data modify storage tutu_: rotate.out.translation[0] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[0]"},{type:storage,storage:"tutu_:",path:"rotate.in.origin[0]"}]}
data modify storage tutu_: rotate.out.translation[1] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[1]"},{type:storage,storage:"tutu_:",path:"rotate.in.origin[1]"}]}
data modify storage tutu_: rotate.out.translation[2] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[2]"},{type:storage,storage:"tutu_:",path:"rotate.in.origin[2]"}]}

# R_l = q * R_l
data modify storage tutu_: math.quatmul.in.q1 set from storage tutu_: rotate.in.rotation
data modify storage tutu_: math.quatmul.in.q2 set from storage tutu_: rotate.in.transformation.left_rotation
function tutu_:math/quatmul
data modify storage tutu_: rotate.out.left_rotation set from storage tutu_: math.quatmul.out

# return
return run data modify storage tutu:io out set from storage tutu_: rotate.out

# "Why not set R_r to R_l*R_r and set R_l to R_l*q?" Because this only works for uniform scaling. Combining left_rotataion with the new rotation is valid for any scale.