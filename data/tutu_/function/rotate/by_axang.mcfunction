# convert axang to quaternion
$data modify storage tutu_: convert.axang2quat.in set value $(rotation)
function tutu_:convert/axang2quat
data modify storage tutu:io in.rotation set from storage tutu_: convert.axang2quat.out

# rotate
data modify storage tutu:io in.transformation set from entity @s transformation
$data modify storage tutu:io in.origin set value $(origin)
function tutu:rotate
data modify entity @s transformation set from storage tutu:io out

# return
return 1