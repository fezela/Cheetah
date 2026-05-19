# ThemeManager.gd — add to Project Settings > Globals > Autoload
extends Node

var themes: Dictionary = {}
var active_theme: HexTheme

func _ready() -> void:
	load_themes("res://themes/")
	if themes.is_empty():
		push_error("ThemeManager: no themes found in res://themes/")
	else:
		active_theme = themes.values()[0]
		_debug("active_theme", active_theme.theme_name)
		_debug("themes.size()", themes.size())		

func load_themes(path: String) -> void:
	var dir = DirAccess.open(path)
	if not dir:
		push_error("ThemeManager: themes/ folder not found")
		return
	dir.list_dir_begin()
	var file = dir.get_next()
	while file != "":
		if file.ends_with(".tres"):
			var theme = load(path + file) as HexTheme
			if theme:
				themes[theme.theme_name] = theme
		file = dir.get_next()



func set_theme(name: String) -> void:
	if themes.has(name):
		active_theme = themes[name]
	else:
		push_error("ThemeManager: theme '%s' not found" % name)

func get_color(role: String) -> Color:
	return active_theme.get(role)

func set_role(role: String, slot: String) -> void:
	if active_theme.get(slot):
		active_theme.set(role, active_theme.get(slot))

func create_theme(theme_name: String, c1: Color, c2: Color, c3: Color, c4: Color) -> HexTheme:
	var theme = HexTheme.new()
	theme.theme_name = theme_name
	theme.color1 = c1
	theme.color2 = c2
	theme.color3 = c3
	theme.color4 = c4
	theme.primary   = c1
	theme.secondary = c2
	theme.tertiary  = c3
	theme.highlight = c4
	
	# save to disk
	ResourceSaver.save(theme, "res://themes/%s.tres" % theme_name)
	
	# register it immediately
	themes[theme_name] = theme
	return theme

func rgb2RGBA(r: int, g: int, b: int, a: float = 1.0) -> Color:
	if a > 1.0:
		a = a / 255.0
	return Color(r/255.0, g/255.0, b/255.0, a)

func _debug(key: String, value) -> void:
	var hud = get_tree().get_root().get_node("HexBoard/DebugHUD/VBoxContainer")
	if hud:
		hud.watch(key, value)
