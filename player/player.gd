extends Node2D

const TILE_SIZE := 16
const STEP_SECONDS := 0.18

@export var start_tile := Vector2i(10,6)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = tileToPos(start_tile)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction := Vector2.ZERO
	if Input.is_action_pressed("ui_up"):
		direction = Vector2.UP
	if Input.is_action_pressed("ui_down"):
		direction = Vector2.DOWN
	if Input.is_action_pressed("ui_left"):
		direction = Vector2.LEFT
	if Input.is_action_pressed("ui_right"):
		direction = Vector2.RIGHT
	position += direction * (TILE_SIZE / STEP_SECONDS * delta)

# Converts a tile position to a pixel position on the screen
func tileToPos(tile: Vector2i) -> Vector2:
	return(Vector2(tile) + Vector2(0.5, 1.0)) * TILE_SIZE
