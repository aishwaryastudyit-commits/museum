extends Camera3D

@export var mouse_sensitivity := 0.003

var pitch := 0.0

func _ready():
	current = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		# Rotate the character (parent) left/right
		get_parent().rotate_y(-event.relative.x * mouse_sensitivity)

		# Rotate camera up/down
		pitch -= event.relative.y * mouse_sensitivity
		pitch = clamp(pitch, deg_to_rad(-80), deg_to_rad(80))
		rotation.x = pitch

	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
