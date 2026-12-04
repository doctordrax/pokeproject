class_name GlobalMovement

enum Dir {UP, RIGHT, DOWN, LEFT}
enum Moved {STEP, TURN, BLOCK}

const STEP_SECONDS := 0.18
const TURN_SECONDS := 0.1

class MoveResult:
	var outcome: Moved
	# end loc
	var tile: Vector2i
	# end dir
	var facing: Dir
	# movement cooldown
	var cooldown: float
	
	func _init(newOutcome: Moved, newTile: Vector2i, newFacing: Dir, newCooldown: float) -> void:
		outcome = newOutcome
		tile = newTile
		facing = newFacing
		cooldown = newCooldown

static func evaluate(mapSize: Vector2i, tile: Vector2i, facing: Dir, direction: Dir) -> MoveResult:
	# turn with cooldown
	if direction != facing:
		return MoveResult.new(Moved.TURN, tile, direction, TURN_SECONDS)
	# calculate target tile
	var dest := tile + dirVect(direction)
	# boundary
	if not Rect2i(Vector2i.ZERO, mapSize).has_point(dest):
		return MoveResult.new(Moved.BLOCK, tile, facing, 0.0)
	# otherwise move
	return MoveResult.new(Moved.STEP, dest, facing, STEP_SECONDS)

static func dirVect(direction: Dir) -> Vector2i:
	match direction:
		Dir.UP:
			return Vector2i.UP
		Dir.RIGHT:
			return Vector2i.RIGHT
		Dir.DOWN:
			return Vector2i.DOWN
		_:
			return Vector2i.LEFT
			
static func opposite(direction: Dir) -> Dir:
	return ((direction + 2 ) % 4) as Dir
