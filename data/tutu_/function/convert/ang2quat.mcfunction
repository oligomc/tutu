#> convert euler angle rotation a = [ax, ay, az] to normalized quaternion rotation q = [qx, qy, qz, qw] 
# the conversion of euler angles a = [ax, ay, az] over the axes yaw (z), pitch (y), roll (x) into quaternion q = [qx, qy, qz, qw] in the order z->y->x is:
# [qx = sin(0.008726646*ax)cos(0.008726646*ay)cos(0.008726646*az) - cos(0.008726646*ax)sin(0.008726646*ay)sin(0.008726646*az),
#  qy = cos(0.008726646*ax)sin(0.008726646*ay)cos(0.008726646*az) + sin(0.008726646*ax)cos(0.008726646*ay)sin(0.008726646*az),
#  qz = cos(0.008726646*ax)cos(0.008726646*ay)sin(0.008726646*az) - sin(0.008726646*ax)sin(0.008726646*ay)cos(0.008726646*az),
#  qw = cos(0.008726646*ax)cos(0.008726646*ay)cos(0.008726646*az) + sin(0.008726646*ax)sin(0.008726646*ay)sin(0.008726646*az)]
# where 0.008726646 is (pi/180) * (1/2) to convert half angles from degrees to radians

# [qx, qy, qz, qw]
data modify storage tutu_: convert.ang2quat.out[0] set compute default float tutu_:convert/ang2quat/qx
data modify storage tutu_: convert.ang2quat.out[1] set compute default float tutu_:convert/ang2quat/qy
data modify storage tutu_: convert.ang2quat.out[2] set compute default float tutu_:convert/ang2quat/qz
data modify storage tutu_: convert.ang2quat.out[3] set compute default float tutu_:convert/ang2quat/qw