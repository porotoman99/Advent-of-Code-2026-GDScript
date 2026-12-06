extends Node2D

const WAYPOINTS = "roygbv"
const COLORS = [
	Color(1.0, 0.0, 0.0, 1.0),
	Color(1.0, 0.5, 0.0, 1.0),
	Color(1.0, 1.0, 0.0, 1.0),
	Color(0.0, 1.0, 0.0, 1.0),
	Color(0.0, 0.0, 1.0, 1.0),
	Color(1.0, 0.0, 1.0, 1.0),
]

func set_eye_color(waypoint: String):
	var color = COLORS[WAYPOINTS.find(waypoint)]
	$Panel14.get_theme_stylebox("panel").bg_color = color
