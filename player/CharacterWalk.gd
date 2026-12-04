class_name CharacterWalk

var distance := 0.0
var previous := Vector2.ZERO
var hasPrevious := false

func frame(tile: Vector2, moving: bool, walkFrame: Array[int], perTile: int) -> int:
	if hasPrevious:
		distance += maxf(absf(tile.x - previous.x), absf(tile.y - previous.y))
	previous = tile
	hasPrevious = true
	if not moving or walkFrame.is_empty():
		return 0
	var index := int(floor((distance + 0.00001) * perTile)) % walkFrame.size()
	return walkFrame[index]
