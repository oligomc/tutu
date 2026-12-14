#> calculate affine transformation f(x) = A*x + t about origin o = [ox, oy, oz] 
# input affine transformation A sourced from tutu:io in.transformation
# input origin p sourced from tutu:io in.origin
# output transformation stored in tutu:io out
# implementation adapted from https://gamedev.stackexchange.com/a/19307
# the transformation f(v, p) of vector v = [vx, vy, vz] about origin o = [ox, oy, oz] from a previous affine transformation A = R_r*s*R_l is: f(v, p) = p + R_r*s*R_l*(v - p) + t
# where R_r is the right rotation quaternion, s is the scalar matrix, R_l is the left rotation quaternion, and t is the translation
# for v = [0,0,0], this becomes: f(p) = R_r*s*R_l*-o + o + t

# init
data modify storage tutu_: transform.in set value {origin:[0f,0f,0f],transformation:{right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}
data modify storage tutu_: transform.in merge from storage tutu:io in
data modify storage tutu_: transform.out set from storage tutu_: transform.in.transformation

# temp vector v = -o
data modify storage tutu_: math.vecrot.in.vec[0] set compute default float {type:negate,input:{type:storage,storage:"tutu_:",path:"transform.in.origin[0]"}}
data modify storage tutu_: math.vecrot.in.vec[1] set compute default float {type:negate,input:{type:storage,storage:"tutu_:",path:"transform.in.origin[1]"}}
data modify storage tutu_: math.vecrot.in.vec[2] set compute default float {type:negate,input:{type:storage,storage:"tutu_:",path:"transform.in.origin[2]"}}

# rotate v by R_r
data modify storage tutu_: math.vecrot.in.quat set from storage tutu_: transform.in.transformation.right_rotation
function tutu_:math/vecrot

# scale v by s
data modify storage tutu_: math.vecrot.in.vec[0] set compute default float {type:mul,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[0]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.scale[0]"}]}
data modify storage tutu_: math.vecrot.in.vec[1] set compute default float {type:mul,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[1]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.scale[1]"}]}
data modify storage tutu_: math.vecrot.in.vec[2] set compute default float {type:mul,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[2]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.scale[2]"}]}

# rotate v by R_l
data modify storage tutu_: math.vecrot.in.quat set from storage tutu_: transform.in.transformation.left_rotation
function tutu_:math/vecrot

# sum v, o, and t 
data modify storage tutu_: transform.out.translation[0] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[0]"},{type:storage,storage:"tutu_:",path:"transform.in.origin[0]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.translation[0]"}]}
data modify storage tutu_: transform.out.translation[1] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[1]"},{type:storage,storage:"tutu_:",path:"transform.in.origin[1]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.translation[1]"}]}
data modify storage tutu_: transform.out.translation[2] set compute default float {type:add,inputs:[{type:storage,storage:"tutu_:",path:"math.vecrot.out[2]"},{type:storage,storage:"tutu_:",path:"transform.in.origin[2]"},{type:storage,storage:"tutu_:",path:"transform.in.transformation.translation[2]"}]}

# return
return run data modify storage tutu:io out set from storage tutu_: transform.out