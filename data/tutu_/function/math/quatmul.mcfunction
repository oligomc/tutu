#> multiply quaternion q1 = [qx1, qy1, qz1, qw1] by quaternion q2 = [qx2, qy2, qz2, qw2] to get quaternion q' = [qx', qy', qz', qw']
# input quaternion q1 sourced from tutu_: math.quatmul.in.q1
# input quaternion q sourced from tutu_: math.quatmul.in.q2
# output quaternion q' stored in tutu_: math.quatmul.out
# implementation adapted from https://www.mathworks.com/help/aeroblks/quaternionmultiplication.html
# q' = q1q2 follows:
# [qx' = qw2*qx1 + qx2*qw1 - qy2*qz1 + qz2*qy1,
#  qy' = qw2*qy1 + qx2*qz1 + qy2*qw1 - qz2*qx1,
#  qz' = qw2*qz1 - qx2*qy1 + qy2*qx1 + qz2*qw1,
#  qw' = qw2*qw1 - qx2*qx1 - qy2*qy1 - qz2*qz1]
# which can be rewritten as:
# out[0] = q2[0]*q1[3] + q2[3]*q1[0] + q2[2]*q1[1] - q2[1]*q1[2]
# out[1] = q2[1]*q1[3] + q2[3]*q1[1] + q2[0]*q1[2] - q2[2]*q1[0]
# out[2] = q2[2]*q1[3] + q2[3]*q1[2] + q2[1]*q1[0] - q2[0]*q1[1]
# out[3] = q2[3]*q1[3] - q2[0]*q1[0] - q2[1]*q1[1] - q2[2]*q1[2]

# qx'
data modify storage tutu_: math.quatmul.out[0] set compute default float tutu_:math/quatmul/qx

# qy'
data modify storage tutu_: math.quatmul.out[1] set compute default float tutu_:math/quatmul/qy

# qz'
data modify storage tutu_: math.quatmul.out[2] set compute default float tutu_:math/quatmul/qz

# qw'
data modify storage tutu_: math.quatmul.out[3] set compute default float tutu_:math/quatmul/qw