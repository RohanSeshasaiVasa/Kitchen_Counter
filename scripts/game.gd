extends Node

enum Stage { SCOUT, GO_HOME, HARVEST, RETURN }

const KITCHEN := "res://scenes/kitchen.tscn"
const COLONY := "res://scenes/colony.tscn"
const SAVE_PATH := "user://best.cfg"
const TITLE := "res://scenes/title.tscn"
const WIN := "res://scenes/win.tscn"

var stage := Stage.SCOUT
var scent := PackedVector2Array()
var ants_lost := 0
var squashing := false
var intro_done := false
var run_time := 0.0
var running := false
var best_time := 0.0
var new_best := false

func _ready() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		best_time = cfg.get_value("score", "best_time", 0.0)

func _process(delta: float) -> void:
	if running:
		run_time += delta

func start_run() -> void:
	stage = Stage.SCOUT
	scent.clear()
	ants_lost = 0
	run_time = 0.0
	running = true

func finish_run() -> void:
	running = false
	new_best = best_time == 0.0 or run_time < best_time
	if new_best:
		best_time = run_time
		var cfg := ConfigFile.new()
		cfg.set_value("score", "best_time", best_time)
		cfg.save(SAVE_PATH)
	
func time_text(t: float) -> String:
	return "%d:%04.1f" % [floori(t / 60.0), fmod(t, 60.0)]
	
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
	
