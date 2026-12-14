#> convert unit axis-angle rotation n = {axis: [x, y, z], angle: w} to normalized quaternion rotation q = [qx, qy, qz, qw]
# input axis angle n sourced from tutu:io in.rotation as a list of 3 floats from -1f..1f and a float from -180..180 degrees, respectively 
# output quaternion q stored in tutu:io out as a list of 4 floats from -1f..1f

# axis angle n = {axis: [x, y, z], angle: w} to quaternion q = [qx, qy, qz, qw]
data modify storage tutu_: convert.axang2quat.in set from storage tutu:io in.rotation
function tutu_:convert/axang2quat
return run data modify storage tutu:io out set from storage tutu_: convert.axang2quat.out