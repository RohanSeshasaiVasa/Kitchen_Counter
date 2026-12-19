class_name Player
extends CharacterBody2D
	
@export var speed := 120.0
	
var trail: Array[Vector2] = []
var home := false
var waiting := false
var dropped := 0
		
func _ready() -> void:
	add_to_group("ants")
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("command") and Game.stage in [Game.Stage.HARVEST, Game.Stage.RETURN]:
		waiting = not waiting
		Hud.show_line("Workers: WAIT (Space to call)" if waiting else "Workers: FOLLOW (Space to wait)")
		
func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("left", "right", "up", "down")
	velocity = dir * speed
	move_and_slide()
	if dir != Vector2.ZERO:
		rotation = lerp_angle(rotation, dir.angle(), 0.25)
		
	if trail.is_empty() or global_position.distance_to(trail[0]) > 3.0:
		trail.push_front(global_position)
		dropped += 1
		if trail.size() > 5000:
			trail.pop_back()
