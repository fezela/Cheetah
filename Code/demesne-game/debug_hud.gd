# DebugHUD.gd — attach to a CanvasLayer > VBoxContainer
extends VBoxContainer

var _goalofthis = "Hide Debug"
var _nextgoal = "Show Debug"
var _watches: Dictionary = {}
var _visible := true

@onready var settings_panel = $"../../SettingsPanel"
func _ready() -> void:
	# Style the panel
	var panel = PanelContainer.new() #Ask about panels
	add_child(panel)
	$Settings_IO.text = "Settings"
	$Toggle_IO.pressed.connect(_on_toggle_pressed)
	$Settings_IO.pressed.connect(_on_settings_button_pressed)
	$Toggle_IO.text = _goalofthis
	
	
func watch(key: String, value) -> void:
	if not _watches.has(key):
		var label = Label.new()
		label.name = key
		add_child(label)
		_watches[key] = label
	_watches[key].text = "%s: %s" % [key, str(value)]

func _on_toggle_pressed() -> void:
	_visible = !_visible
	var btn = get_child(0) #button is always first child
	$Toggle_IO.text = "Hide Debug" if _visible else "Show Debug"
	for label in _watches.values():
		label.visible = _visible
		
func _on_settings_button_pressed() -> void:
	settings_panel.toggle()
	
