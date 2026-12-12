extends Node2D

func _ready() -> void:
	$Camera/FadePlayer.play("Fade_in")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("test button"):
		next_level()

func next_level():
	var current_level: Node = get_child(-1)
	var next_level_number = current_level.scene_file_path.to_int() + 1
	
	var next_level_path = "res://scenes/levels/level_" + str(next_level_number) + ".tscn"
	
	var newLevel:PackedScene = load(next_level_path)
	current_level.replace_by(newLevel.instantiate())
	current_level.queue_free()
	
	print(current_level)
	print(next_level_number)
	print(next_level_path)
	print(newLevel)
