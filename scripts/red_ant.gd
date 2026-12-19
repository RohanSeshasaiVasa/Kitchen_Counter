extends CharacterBody2D

enum State { PATROL, CHASE, RETURN }

@export var route: Node2D
@export var speed := 70.0
@export var chase_speed := 100.0
@export var give_up_range := 180.0
@export var leash := 350.0

var points: Array[Vector2] = []
var next := 0
var state := State.PATROL
var target: Node2D = null
var left_route_at := Vector2.ZERO

func _ready() -> void:
	for marker: Node2D in route.get_children():
		points.append(marker.global_position)
	
func _physics_process(_delta: float) -> void:
	match state:
		State.PATROL:
			var seen := _look()
			if seen:
				target = seen
				left_route_at = global_position
				state = State.CHASE
			elif _walk_to(points[next], speed):
				next = (next + 1) % points.size()
		State.CHASE:
			if _lost_target():
				state = State.RETURN
			else:
				_walk_to(target.global_position, chase_speed)
		State.RETURN:
			if _walk_to(left_route_at, speed):
				state = State.PATROL
				
	$Alert.visible = state == State.CHASE
	$Alert.global_position = global_position + Vector2(-5, -40)
	
func _look() -> Node2D:
	for body in $Eyes.get_overlapping_bodies():
		if body.is_in_group("ants") and body.visible:
			return body
	return null
	
func _lost_target() -> bool:
	return not is_instance_valid(target) or not target.visible \
		or global_position.distance_to(target.global_position) > give_up_range \
		or global_position.distance_to(left_route_at) > leash

func _walk_to(goal: Vector2, move_speed: float) -> bool:
	if global_position.distance_to(goal) < 4.0:
		return true
	velocity = global_position.direction_to(goal) * move_speed
	move_and_slide()
	rotation = lerp_angle(rotation, velocity.angle(), 0.2)
	return false
