@tool
class_name HexTheme
extends Resource

@export var theme_name: String = "Godot"
@export var color1: Color = Color(.2, .5, .8, .8)
@export var color2: Color = Color(.1, .1, .1)
@export var color3: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var color4: Color = Color(.4, .75, 1.0, .9)

# assignable roles
@export var primary:   Color
@export var secondary: Color
@export var tertiary:  Color
@export var highlight: Color
