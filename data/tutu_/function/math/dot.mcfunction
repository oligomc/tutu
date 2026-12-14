#> calculate dot product d = dot(a, b) of vectors a = [a1, a2, a3] and b = [b1, b2, b3]
# input vector a sourced from tutu_: math.dot.in.a
# input vector b sourced from tutu_: math.dot.in.b
# output product d stored in tutu_: math.dot.out
# dot product d of a = [a1, a2, a3] and b = [b1, b2, b3] is:
# d = a1*b1 + a2*b2 + a3*b3

data modify storage tutu_: math.dot.out set compute default float tutu_:math/dot