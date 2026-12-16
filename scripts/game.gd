extends Node

enum Stage { SCOUT, GO_HOME, HARVEST, RETURN }

const KITCHEN := "res://scenes/kitchen.tscn"
const COLONY := "res://scenes/colony.tscn"

var stage := Stage.SCOUT
var scent := PackedVector2Array()
var ants_lost := 0
var squashing := false

func go_to(scene_path: String) -> void:
	get_tree().change_scene_to_file.call_deferred(scene_path)

func squash(ant: Node2D) -> void:
	if squashing:
		return
	squashing = true
	ants_lost += 1
	Hud.say("SPLAT ! An ant got squashed...")
	ant.get_node("Splat").show()
	get_tree().paused = true
	var sprite: Node2D = ant.get_node("Sprite2D")
	var tween := create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(sprite, "scale", sprite.scale * Vector2(1.8, 0.2), 0.15)
	tween.tween_interval(0.8)
	tween.tween_callback(_restart)
	
func _restart() -> void:
	get_tree().paused = false
	squashing = false
	go_to(KITCHEN)
	
