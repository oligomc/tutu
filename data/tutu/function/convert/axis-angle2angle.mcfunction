#> convert unit axis-angle rotation n = {axis: [x, y, z], angle: w} to euler angle rotation a = [ax, ay, az]
# input axis angle n sourced from tutu:io in.rotation as a list of 3 floats from -1f..1f and a float from -180..180 degrees, respectively
# output euler angles a stored in tutu:io out as a list of 3 floats from -180f..180f degrees

# axis angle n = {axis: [x, y, z], angle: w} to quaternion q = [qx, qy, qz, qw]
data modify storage tutu_: convert.axang2quat.in set from storage tutu:io in.rotation
function tutu_:convert/axang2quat

# quaternion q = [qx, qy, qz, qw] to euler angle a = [ax, ay, az]
data modify storage tutu_: convert.quat2ang.in set from storage tutu_: convert.axang2quat.out
function tutu_:convert/quat2ang
return run data modify storage tutu:io out set from storage tutu_: convert.quat2ang.out