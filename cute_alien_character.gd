extends Node3D

@export var speed := 5.0

@onready var camera = $Camera3D

func _process(delta):
	var direction = Vector3.ZERO

	# Move relative to where the camera is looking
	var forward = -camera.global_transform.basis.z
	var right = camera.global_transform.basis.x

	forward.y = 0
	right.y = 0

	forward = forward.normalized()
	right = right.normalized()

	if Input.is_action_pressed("ui_up"):
		direction += forward

	if Input.is_action_pressed("ui_down"):
		direction -= forward

	if Input.is_action_pressed("ui_left"):
		direction -= right

	if Input.is_action_pressed("ui_right"):
		direction += right

	if direction != Vector3.ZERO:
		direction = direction.normalized()
		position += direction * speed * delta

	# Keep the player on the floor
	position.y = 0.4
