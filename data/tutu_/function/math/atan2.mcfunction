#> calculate arctangent atan2(b, a) in radians
# input a stored in tutu_: math.atan2.in.a
# input b stored in tutu_: math.atan2.in.b
# output stored in tutu_: math.atan2.out
# implementation adapted from https://stackoverflow.com/a/26825029
# arctan(x) can be approximated to <1 float32 ULP on the closed interval [-1,1] by the polynomial P(x):
# P(x) = x + x * x * x * (-0.3333314061164855957031250000000
#              + x * x * ( 0.1999343633651733398437500000000
#              + x * x * (-0.1420701742172241210937500000000
#              + x * x * ( 0.1064479947090148925781250000000
#              + x * x * (-0.0749753713607788085937500000000
#              + x * x * ( 0.0424724444746971130371093750000
#              + x * x * (-0.0158660225570201873779296875000
#              + x * x *   0.0027857523418962955474853515625)))))))
# Any input x < -1, x > 1 can be reduced to [-1,1] using the identity arctan(x) = ±pi/2 - arctan(1/x), giving the piecewise function:
# arctan(x) = {                             P(x)  , -1 ≤ x ≤ 1;
#              +1.57079637050628662109375 - P(1/x), x > 1     ;
#              -1.57079637050628662109375 - P(1/x), x < 1     }
# This means atan2(b, a) becomes:
# atan2(b, a) = {                             P(b / a), if |b| ≤ |a|              ;
#                +1.57079637050628662109375 - P(a / b), if |b| > |a| and a / b ≥ 0;
#                -1.57079637050628662109375 - P(a / b), if |b| > |a| and a / b < 0}
# Accounts for +/-Infinityf

data modify storage tutu_: math.atan2.out set compute default float tutu_:math/atan2