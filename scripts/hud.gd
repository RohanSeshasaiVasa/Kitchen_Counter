extends CanvasLayer

@onready var label: Label = $Label
@onready var lost: Label = $Lost
@onready var far: Label = $Far
@onready var clock: Label = $Clock
@onready var line: Label = $Line
@onready var pause_menu: Control = $PauseMenu
@onready var tip: Control = $Tip

var seen_tips: Array[String] = []

func _ready() -> void:
	$PauseMenu/Menu/Resume.pressed.connect(toggle_pause)
	$PauseMenu/Menu/Quit.pressed.connect(_on_quit)
	$Tip/Box/Ok.pressed.connect(_on_tip_ok)

func _process(_delta: float) -> void:
	lost.text = "Ants lost: %d" % Game.ants_lost
	clock.text = "Time " + Game.time_text(Game.run_time)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and Game.running and not Game.squashing and not tip.visible:
		toggle_pause()
		
func toggle_pause() -> void:
	pause_menu.visible = not pause_menu.visible
	get_tree().paused = pause_menu.visible
	if pause_menu.visible:
		$PauseMenu/Menu/Resume.grab_focus()

func _on_quit() -> void:
	toggle_pause()
	Game.running = false
	Game.go_to(Game.TITLE)
	
func tip_once(id: String, heading: String, text: String) -> void:
	if id in seen_tips:
		return
	seen_tips.append(id)
	$Tip/Box/Heading.text = heading
	$Tip/Box/Text.text = text
	tip.show()
	get_tree().paused = true
	$Tip/Box/Ok.grab_focus()
	
func _on_tip_ok() -> void:
	tip.hide()
	get_tree().paused = false
	
func say(text: String) -> void:
	label.text = text
	
func show_distance(text: String) -> void:
	far.text = text

func show_line(text: String) -> void:
	line.text = text
