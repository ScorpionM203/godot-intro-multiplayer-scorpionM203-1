extends Area2D

@export var projectile_sprite = AnimatedSprite2D

var flip_projectile = true

func _ready() -> void:
	if flip_projectile:
		projectile_sprite.flip_h = true
		
