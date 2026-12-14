# rotate
$data modify storage tutu:io in.rotation set value $(rotation)
data modify storage tutu:io in.transformation set from entity @s transformation
$data modify storage tutu:io in.origin set value $(origin)
function tutu:rotate
data modify entity @s transformation set from storage tutu:io out

# return
return 1