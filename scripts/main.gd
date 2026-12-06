extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	pass


func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("Lclick"):
	if Input.is_action_pressed("Lclick"):
		var copy := $Sprite0001.duplicate()
		$Dupes.add_child(copy)
		$Sprite0001.position = get_local_mouse_position()
