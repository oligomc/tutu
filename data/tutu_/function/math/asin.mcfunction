#> calculate arcsin asin(a) in radians
# input a stored in tutu_: math.asin.in
# output stored in tutu_: math.asin.out
# implementation adapted from https://dsp.stackexchange.com/a/25771 using a modified Remez polynomial and setup
# Any input out of the domain [-1, 1] returns NaN
# arcsin(x) can be approximated to worst case ~2 float32 ULP on the closed interval [-0.5,0.5] by the polynomial P(x):
# P(x) = x + x^3 * ((((0.0421632975  * x^2
#                    + 0.0241775848) * x^2
#                    + 0.0454718806) * x^2
#                    + 0.0749557316) * x^2
#                    + 0.1666669550)
# All other inputs can be evaluated using the same polynomial with reduced inputs:
# 1.57079637050628662109375 - 2 * P(sqrt((1 - x) * 0.5))

data modify storage tutu_: math.asin.out set compute default float tutu_:math/asin