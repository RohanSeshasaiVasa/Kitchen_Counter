class_name Player
extends CharacterBody2D

@export var speed := 120.0

var trail: Array[Vector2] = []
var home := false

func _ready() -> void:
	add_to_group("ants")
	
func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("left", "right", "up", "down")
	velocity = dir * speed
	move_and_slide()
	if dir != Vector2.ZERO:
		rotation = lerp_angle(rotation, dir.angle(), 0.25)

	if trail.is_empty() or global_position.distance_to(trail[0]) > 3.0:
		trail.push_front(global_position)
		if trail.size() > 300:
			trail.pop_back()
