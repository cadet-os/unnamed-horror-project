extends PanelContainer

@export var isPaused = false; # made this in case the game needs to check this.
@onready var pause_panel = get_node(".")
var mainmenu_btn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	process_mode = pause_panel.PROCESS_MODE_ALWAYS
	
	pause_panel.visible = false
	get_tree().paused = false
	
	var mainmenu_btn = get_node("VBoxContainer/Main Menu")

func _process(delta: float) -> void:
	pass

func _input(event):
	# OPEN PAUSE MENU w/ ESC
	if (event is InputEventKey and event.pressed):
		if event.keycode == KEY_ESCAPE:
			pauseState()
	# END PAUSE MENU w/ ESC

func _on_resume_pressed() -> void:
	pauseState()

func _on_settings_pressed() -> void: # in future, make this popup instead of change scenes?
	pauseState() # MUST unpause so UI is interactable after toggle.
	get_tree().change_scene_to_file("res://scenes/menus/settings_menu.tscn")

func _on_main_menu_pressed() -> void:
	pauseState() # MUST unpause so UI is interactable after toggle.
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")

func pauseState(): # toggles pause state
	isPaused = !isPaused
	pause_panel.visible = !pause_panel.visible
	get_tree().paused = !get_tree().paused
