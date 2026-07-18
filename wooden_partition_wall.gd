extends Node3D

@export var open_angle := 90.0
@export var open_speed := 2.0

var opening := false

func _process(delta):
	if opening:
		rotation.y = lerp_angle(
			rotation.y,
			deg_to_rad(open_angle),
			open_speed * delta
		)

func _on_area_3d_body_entered(body):
	if body.name == "Sketchfab_Scene3":
		opening = true

func _on_area3d_body_exited(body):
	if body.name == "Sketchfab_Scene3":
		opening = false
