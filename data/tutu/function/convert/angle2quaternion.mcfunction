#> convert euler angle rotation a = [ax, ay, az] to normalized quaternion rotation q = [qx, qy, qz, qw] 
# input euler angles a sourced from tutu:io in.rotation as a list of 3 floats from -180f..180f degrees
# output quaternion q stored in tutu:io out as a list of 4 floats from -1f..1f

# euler angle a = [ax, ay, az] to quaternion q = [qx, qy, qz, qw]
data modify storage tutu_: convert.ang2quat.in set from storage tutu:io in.rotation
function tutu_:convert/ang2quat
return run data modify storage tutu:io out set from storage tutu_: convert.ang2quat.out