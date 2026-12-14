# merge data
$data modify storage tutu:io in.transformation set value $(transformation)
$data modify storage tutu:io in.origin set value $(origin)
function tutu:transform
data modify entity @s transformation set from storage tutu:io out

# return
return 1