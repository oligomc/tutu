# merge data
data modify storage tutu:io in.transformation set value {right_rotation:{axis:[0f,0f,0f],angle:0f},left_rotation:{axis:[0f,0f,0f],angle:0f}}
$data modify storage tutu:io in.transformation merge value $(transformation)
$data modify storage tutu:io in.origin set value $(origin)

# convert right_rotation to quaternion
data modify storage tutu_: convert.axang2quat.in set from storage tutu:io in.transformation.right_rotation
function tutu_:convert/axang2quat
data modify storage tutu:io in.transformation.right_rotation set from storage tutu_: convert.axang2quat.out

# convert left_rotation to quaternion
data modify storage tutu_: convert.axang2quat.in set from storage tutu:io in.transformation.left_rotation
function tutu_:convert/axang2quat
data modify storage tutu:io in.transformation.left_rotation set from storage tutu_: convert.axang2quat.out

# transform
function tutu:transform
data modify entity @s transformation set from storage tutu:io out

# return
return 1