class_name Player
extends CharacterBody2D

@export var speed := 120.0

func _ready() -> void:
	add_to_group("ants")
	
func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("left", "right", "up", "down")
	velocity = dir * speed
	move_and_slide()
	if dir != Vector2.ZERO:
		rotation = lerp_angle(rotation, dir.angle(), 0.25)
