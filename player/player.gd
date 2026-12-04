extends Node2D

enum MoveState {IDLE, WALK}

const TILE_SIZE := 16
const RETRY_SECONDS := 0.04
const RUN_STEP_SECONDS := GlobalMovement.STEP_SECONDS/2
const MOVE_ACTIONS: Array[StringName] = [&"move_up", &"move_right", &"move_down", &"move_left"]

@export var startTile:= Vector2i(10,6)
@export var startFacing: GlobalMovement.Dir = GlobalMovement.Dir.DOWN
@export var mapSize := Vector2i(20,11)
@export var sheet: CharacterSheet

var tile: Vector2i
var facing: GlobalMovement.Dir
var held: Array[GlobalMovement.Dir] = []
var moveState := MoveState.IDLE
var timer := 0.0
var delay := 0.0
var stepSeconds := GlobalMovement.STEP_SECONDS
var fromPos := Vector2.ZERO
var toPos := Vector2.ZERO
var keepWalking := false
var walkState := CharacterWalk.new()

@onready var sprite: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tile = startTile
	facing = startFacing
	position = tileToPos(tile)
	sprite.texture = sheet.texture
	sprite.offset = Vector2(-sheet.frameSize.x / 2.0, -sheet.frameSize.y)
	pose()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	delay = maxf(0.0, delay - delta)
	match moveState:
		MoveState.IDLE:
			idle()
		MoveState.WALK:
			position = fromPos.lerp(toPos, clampf(timer / stepSeconds, 0.0, 1.0))
			if timer >= stepSeconds:
				setMoveState(MoveState.IDLE)
				keepWalking = true
				idle()
	pose()
				
# check movement inputs				
func idle() -> void:
	var inStop := keepWalking
	keepWalking = false
	updateHeld()
	var dir := heldDirection()
	if dir != -1 and delay <= 0.0:
		tryMove(dir as GlobalMovement.Dir, inStop, isRunning())

# determine move, turn, or no movement
func tryMove(dir: GlobalMovement.Dir, inStop: bool, running:bool) -> void:
	var result := GlobalMovement.evaluate(mapSize, tile, facing, dir)
	
	if inStop and result.outcome == GlobalMovement.Moved.TURN:
		var keepWalk := GlobalMovement.evaluate(mapSize, tile, dir, dir)
		if keepWalk.outcome == GlobalMovement.Moved.STEP:
			result = keepWalk
	
	tile = result.tile
	facing = result.facing
	match result.outcome:
		GlobalMovement.Moved.STEP:
			stepSeconds = RUN_STEP_SECONDS if running else result.cooldown
			fromPos = position
			toPos = tileToPos(tile)
			setMoveState(MoveState.WALK)
		GlobalMovement.Moved.TURN:
			delay = result.cooldown
		GlobalMovement.Moved.BLOCK:
			delay = RETRY_SECONDS

# set movement state & restart timer		
func setMoveState(next: MoveState) -> void:
	moveState = next
	timer = 0.0

# converts a tile position to a pixel position on the screen
func tileToPos(target: Vector2i) -> Vector2:
	return(Vector2(target) + Vector2(0.5, 1.0)) * TILE_SIZE
	
# update which directional inputs are pressed
func updateHeld() -> void:
	for dir: GlobalMovement.Dir in GlobalMovement.Dir.values():
		if not Input.is_action_pressed(MOVE_ACTIONS[dir], true):
			held.erase(dir)
		elif not held.has(dir):
			held.append(dir)

# pick newest direction, stop if opposite directions are pressed			
func heldDirection () -> int:
	for i in range(held.size() - 1, -1, -1):
		var dir := held[i]
		if not held.has(GlobalMovement.opposite(dir)):
			return dir
	return -1

# hold B (back/cancel) to run
func isRunning() -> bool:
	return Input.is_action_pressed(&"ui_cancel", true)
	
# which animation frame go get
func pose() -> void:
	var column := walkState.frame(position / TILE_SIZE, moveState == MoveState.WALK, sheet.walkFrame, sheet.framePerTile)
	sprite.region_rect = sheet.region(facing, column)
	sprite.flip_h = sheet.mirrored(facing, column)
	
