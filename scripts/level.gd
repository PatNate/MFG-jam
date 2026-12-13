class_name Level
extends Node2D

#@onready var gramps: CharacterBody2D = $"../Gramps"
#@onready var spawn: Marker2D = $Spawn

func _ready() -> void:
	$PathfindRegion.bake_navigation_polygon()
	#gramps.global_position = spawn.global_position
