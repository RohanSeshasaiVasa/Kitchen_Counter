extends CharacterBody2D

@export var leader: Player
@export var place_in_line := 1
@export var gap := 6

var steps := 0
var seen := 0

func _ready() -> void:
	add_to_group("ants")
	steps = place_in_line * gap
	
func _physics_process(_delta: float) -> void:
	if leader == null:
		return
	modulate.a = 0.5 if leader.waiting and not leader.home else 1.0
	var new_crumbs := leader.dropped - seen
	seen = leader.dropped
	if leader.waiting and not leader.home:
		steps += new_crumbs
		return
		
	var my_spot := place_in_line * gap
	
	if leader.home and steps > 0:
		steps -= 1
	elif steps > my_spot:
		steps -= 1
		
	if steps >= leader.trail.size():
		return
	var target := leader.trail[steps]
	if global_position.distance_to(target) > 0.5:
		rotation = lerp_angle(rotation, (target - global_position).angle(), 0.3)
		global_position = global_position.lerp(target, 0.3)
	
