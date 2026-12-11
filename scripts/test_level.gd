class_name Level
extends Node2D

func _ready() -> void:
	$PathfindRegion.bake_navigation_polygon()
