#> convert euler angle rotation a = [ax, ay, az] to unit axis-angle rotation n = {axis: [x, y, z], angle: w}
# input euler angles sourced from tutu:io in.rotation as a list of 3 floats from -180f..180f degrees
# output axis angle n stored in tutu:io out as a list of 3 floats from -1f..1f and a float from -180..180 degrees, respectively 

# euler angles a = [ax, ay, az] to quaternion q = [qx, qy, qz, qw]
data modify storage tutu_: convert.ang2quat.in set from storage tutu:io in.rotation
function tutu_:convert/ang2quat

# quaternion q = [qx, qy, qz, qw] to axis angle n = {axis: [x, y, z], angle: w}
data modify storage tutu_: convert.quat2axang.in set from storage tutu_: convert.ang2quat.out
function tutu_:convert/quat2axang
return run data modify storage tutu:io out set from storage tutu_: convert.quat2axang.out