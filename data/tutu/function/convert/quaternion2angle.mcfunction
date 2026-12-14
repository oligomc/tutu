#> convert normalized quaternion rotation q = [qx, qy, qz, qw] to euler angle rotation a = [ax, ay, az] 
# input quaternion q sourced from tutu:io in.rotation as a list of 4 floats from -1f..1f
# output euler angles a stored in tutu:io out as a list of 3 floats from -180f..180f degrees 

# quaternion q = [qx, qy, qz, qw] to euler angle a = [ax, ay, az]
data modify storage tutu_: convert.quat2ang.in set from storage tutu:io in.rotation
function tutu_:convert/quat2ang
return run data modify storage tutu:io out set from storage tutu_: convert.quat2ang.out