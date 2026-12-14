# Transformation Utilities, Twice Updated! (`tutu`)
Provides several functions to improve display entity transformations. Includes transformations about arbitrary points, relative rotations, and conversions between rotation formats!
<p align="center">
  <img src="tutu.gif">
</p>

## I/O
Inputs and outputs are kept in the `tutu:io` storage space `in` and `out` tags, respectively. 
## Transformations about arbitrary points
Minecraft display entities use their _world position_ as transformation origins. Tutu lets you define the origin at an _arbitrary position_ using `tutu:transform`:
```mcfunction
data modify storage tutu:io in set value {origin: <ORIGIN>, transformation: <TRANSFORMATION>}
function tutu:transform
data modify entity <ENTITY> transformation set from storage tutu:io out
```
- `<ORIGIN>`: The position of the transformation origin _relative to the entity_.
- `<TRANSFORMATION>`: A decomposed affine transformation with quaternion rotations
- `<ENTITY>`: The display entity to transform.

For convenience, transformations can be specified in a single command using the _function tags_ `#tutu:transform/by_<FORMAT>`:
```mcfunction
execute as <ENTITY> run function #tutu:transform/by_<FORMAT> {origin: <ORIGIN>, transformation: <TRANSFORMATION>}
```
- `<FORMAT>` is the rotation convention, either: `quaternion`, `axis-angle`, or `angle`. See the [Example](#example-making-a-spinning-globe) and [Conversions between rotation formats](#conversions-between-rotation-formats) sections for details
- If `<ENTITY>` is a display entity, its current transformation will be updated automatically
## Relative rotations
Minecraft display transformations are absolute. Tutu lets you _rotate relative to a previous transformation_ using `tutu:rotate`:
```mcfunction
data modify storage tutu:io in set value {origin: <ORIGIN>, rotation: <ROTATION>, transformation: <TRANSFORMATION>}
function tutu:rotate
data modify entity <ENTITY> transformation set from storage tutu:io out
```
- `<ORIGIN>`: The position of the transformation origin _relative to the entity_
- `<ROTATION>`: The rotation quaternion to add
- `<TRANSFORMATION>`: A decomposed affine transformation with quaternion rotations
- `<ENTITY>`: The display entity to rotate

Like transformations, rotations can be specified in a single command using the _function tags_ `#tutu:rotate/by_<FORMAT>`:
```mcfunction
execute as <ENTITY> run function #tutu:rotate/by_<FORMAT> {origin: <ORIGIN>, rotation: <ROTATION>}
```
- `<FORMAT>` is the rotation convention, either: `quaternion`, `axis-angle`, or `angle`. See the [Example](#example-making-a-spinning-globe) and [Conversions between rotation formats](#conversions-between-rotation-formats) sections for details
- If `<ENTITY>` is a display entity, supplies its current transformation into `<TRANSFORMATION>` and updates it with the new value automatically
## Conversions between rotation formats
Quaternions are essential for display entities and this datapack, however, they can be unintuitive to use. Tutu provides conversions between several rotation conventions using `tutu:convert/<OLD_FORMAT>2<NEW_FORMAT>`:
```mcfunction
data modify storage tutu:io in.rotation set value <OLD_FORMAT>
function tutu:convert/<OLD_FORMAT>2<NEW_FORMAT>
```
where `<OLD_FORMAT>` and `<NEW_FORMAT>` are any of the following rotation conventions: 
1. `angle`: A list of 3 euler angles from `-180.0..179.99` degrees.
2. `axis-angle`: A compound containing an `axis` _unit_ vector and an `angle` from `-180.0..179.99` degrees, 
3. `quaternion`: A list of 4 _unit_ quaternion elements from `-1..1`.
## Example: Making a spinning globe
<p align="center">
  <img src="globe.gif", width="200">
</p>

**init.mcfunction**
```mcfunction
# summon item display
summon item_display 0. 0. 0. {Tags: [demo], item: {id: player_head, components: {...}}}

# turn item display
execute as @e[tag=demo] run function #tutu:transform/by_angle {origin: [0., -0.25, 0.], transformation: {right_rotation:[0., 0., 23.], scale: [1., 1., 1.]}}
```

**loop.mcfunction**
```mcfunction
execute as @e[tag=demo] run function #tutu:rotate/by_axis-angle {rotation: {axis: [-0.3978, 0.9175, 0.], angle: 5.}, origin: [0., -0.25, 0.]}
```
First, the player head (item display) is summoned and tilted about its z-axis by 23 degrees with respect to its center using `#tutu:transform` (**init.mcfunction**). A unit-scaled player head (`[1., 1., 1.]`) is half a block tall, so its center is `[0., -0.25, 0.]` relative to the entity's world position.

Next, the item display is revolved abound its oblique axis by 5 degrees with respect to its center using `#tutu:rotate` (**loop.mcfunction**). This rotation can be updated continuously when placed in a ticking function or repeating command block. That's it!