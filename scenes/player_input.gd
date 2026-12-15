class_name PlayerInput
extends Node

var input_dir: Vector2
signal weapon_fired

func _physics_process(delta: float) -> void:
	if is_multiplayer_authority() and get_tree().get_multiplayer().has_multiplayer_peer():
		input_dir = Input.get_vector("left", "right", "up", "down")

		if Input.is_action_just_pressed("fire"):
			weapon_fired.emit()
