# SettingsPanel.gd
extends Panel

@onready var theme_dropdown = []#$VBoxContainer/HBoxContainer/OptionButton
#@onready var visible = false
func _ready() -> void:
	#await ThemeManager.ready
	visible = true
	$VBoxContainer/SettingsLabel.text = "Settings"
	$VBoxContainer/VBoxContainer/ThemeLabel.text = "Themes"
	call_deferred("populate_themes")

func populate_themes() -> void:
	
	_debug("populate called", theme_dropdown.size())
	theme_dropdown.clear()
	for theme_name in ThemeManager.themes.keys():
		theme_dropdown.append(theme_name)
	# set dropdown to current active theme
	_debug("dropdown populate", theme_dropdown)
	
	var current = ThemeManager.active_theme.theme_name
	$"../DebugHUD/VBoxContainer".watch("theme_dropdown size", theme_dropdown.size())
	for i in range(theme_dropdown.size()):
		var btn = Button.new()
		btn.text = theme_dropdown[i]
		
		$VBoxContainer/VBoxContainer/VBoxContainer.add_child(btn)
		#_debug("btn " + str(i), btn.text)
		#_debug("range theme_dropdown.size()", range(theme_dropdown.size()))
		
		if theme_dropdown[i] == current:
			btn.add_theme_color_override("font_color", Color(1.0,.784,.118, 1.0))
		btn.pressed.connect(_on_theme_selected.bind(theme_dropdown[i]))	
	
func _on_theme_selected(theme_name: String) -> void:
	ThemeManager.set_theme(theme_name)
	_redraw()
	for btn in $VBoxContainer/VBoxContainer/VBoxContainer.get_children():
		if btn.text == theme_name:
			btn.add_theme_color_override("font_color", Color(1.0,.784,.118,1.0))
		else:
			btn.remove_theme_color_override("font_color")	


func toggle() -> void:
	visible = !visible
	
func _debug(key: String, value) -> void:
	var hud = get_tree().get_root().get_node("HexBoard/DebugHUD/VBoxContainer")
	if hud:
		hud.watch(key, value)
func _redraw() -> void:
	get_parent().queue_redraw()
