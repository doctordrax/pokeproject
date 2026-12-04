class_name CharacterSheet
extends Resource

@export var texture: Texture2D
@export var frameSize := Vector2i(32, 32)

@export_group("Up")
@export var up: Array[Vector2i] = [Vector2i.ZERO, Vector2i.ZERO, Vector2i.ZERO]
@export var upMirror: Array[bool] = [false, false, false]

@export_group("Right")
@export var right: Array[Vector2i] = [Vector2i.ZERO, Vector2i.ZERO, Vector2i.ZERO]
@export var rightMirror: Array[bool] = [false, false, false]

@export_group("Down")
@export var down: Array[Vector2i] = [Vector2i.ZERO, Vector2i.ZERO, Vector2i.ZERO]
@export var downMirror: Array[bool] = [false, false, false]

@export_group("Left")
@export var left: Array[Vector2i] = [Vector2i.ZERO, Vector2i.ZERO, Vector2i.ZERO]
@export var leftMirror: Array[bool] = [false, false, false]

@export_group("Walk Frames")
@export var walkFrame: Array[int] = [1, 0, 2, 0]
@export var framePerTile := 2

# get rectangle for the frame
func region(facing: GlobalMovement.Dir, column: int) -> Rect2:
	var list := corners(facing)
	if column >= list.size():
		column = 0
	return Rect2(list[column], frameSize)

# check if frame is mirrored
func mirrored(facing: GlobalMovement.Dir, column: int) -> bool:
	var list := mirrorList(facing)
	return column < list.size() and list[column]

# which direction's corner to start the rectangle
func corners(facing: GlobalMovement.Dir) -> Array[Vector2i]:
	match facing:
		GlobalMovement.Dir.UP:
			return up
		GlobalMovement.Dir.RIGHT:
			return right
		GlobalMovement.Dir.DOWN:
			return down
		_:
			return left

# which direction to check which frames need to be mirrored
func mirrorList(facing: GlobalMovement.Dir) -> Array[bool]:
	match facing:
		GlobalMovement.Dir.UP:
			return upMirror
		GlobalMovement.Dir.RIGHT:
			return rightMirror
		GlobalMovement.Dir.DOWN:
			return downMirror
		_:
			return leftMirror
