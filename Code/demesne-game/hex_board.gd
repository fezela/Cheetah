# HexBoard.gd — attach to a Node2D
extends Node2D
@export var hex_size: float = 40.0
@export var board_radius: int = 4        # rings around center
@export var fill_color: Color = Color(0.2, 0.5, 0.8, 0.8)
@export var border_color: Color = Color(0.1, 0.1, 0.1)
@export var border_width: float = 2.0
@export var cols: int = 5
@export var rows: int = 7

var hexes: Array = []          # list of axial coords [q, r]
var hovered: Array = [-999, -999]

func _ready() -> void:
	generate_hex_grid()
	queue_redraw()

func generate_hex_grid() -> void:
	hexes.clear()
	var center_col = cols / 2        # = 2
	var center_row = rows / 2        # = 3

	for q in range(cols):
		var num_rows = rows if q % 2 == 0 else rows - 1
		var axial_q = q - center_col

		for r in range(num_rows):
			var offset_r = r - center_row
			# undo the axial shear so columns stay vertical like your poster board
			var axial_r = offset_r - (axial_q - (axial_q & 1)) / 2
			hexes.append([axial_q, axial_r])

func axial_to_pixel(q: int, r: int) -> Vector2:
	var x = hex_size * 1.5 * q
	var y = hex_size * (sqrt(3) * 0.5 * q + sqrt(3) * r)
	return Vector2(x, y)

func hex_corners(center: Vector2) -> PackedVector2Array:
	var pts = PackedVector2Array()
	for i in range(6):
		var angle_deg = 60.0 * i          # flat-top: start at 0°
		var angle_rad = deg_to_rad(angle_deg)
		pts.append(center + Vector2(cos(angle_rad), sin(angle_rad)) * hex_size)
	return pts

func pixel_to_axial(pos: Vector2) -> Array:
	# invert the axial_to_pixel transform
	var q = pos.x * (2.0 / 3.0) / hex_size
	var r = (-pos.x / 3.0 + (sqrt(3) / 3.0) * pos.y) / hex_size
	return axial_round(q, r)

func axial_round(fq: float, fr: float) -> Array:
	var fs = -fq - fr
	var rq = round(fq); var rr = round(fr); var rs = round(fs)
	var dq = abs(rq - fq); var dr = abs(rr - fr); var ds = abs(rs - fs)
	if dq > dr and dq > ds:
		rq = -rr - rs
	elif dr > ds:
		rr = -rq - rs
	return [int(rq), int(rr)]

func _draw() -> void:
	var center_offset = get_viewport_rect().size / 2.0
	for h in hexes:
		var px = axial_to_pixel(h[0], h[1]) + center_offset
		var corners = hex_corners(px)
		
		var color = ThemeManager.get_color("highlight") if [h[0], h[1]] == hovered else ThemeManager.get_color("primary")
		draw_polygon(corners, [color])
		draw_polyline(corners + PackedVector2Array([corners[0]]), border_color, border_width)

func rgb2RGBA(r: int, g: int, b: int, a: float = 1.0) -> Color:
	if a > 1.0:
		var x = 2
		a = a/255.0
	
	return Color(r/255.0, g/255.0, b/255.0, a)
	

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var local_pos = event.position - get_viewport_rect().size / 2.0
		var new_hover = pixel_to_axial(local_pos)
		$DebugHUD/VBoxContainer.watch("local_pos", local_pos)
		if new_hover != hovered:
			hovered = new_hover
			queue_redraw() #built in that wipes the canvas
