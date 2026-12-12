extends Node2D

func _ready() -> void:
	$Camera/FadePlayer.play("Fade_in")

#func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("test button"):
		#next_level()

func next_level():
	fade_out()
	var current_level: Node = get_child(-1)
	var next_level_number = current_level.scene_file_path.to_int() + 1
	
	var next_level_path = "res://scenes/levels/level_" + str(next_level_number) + ".tscn"
	
	var newLevel = load(next_level_path).instantiate()
	remove_child(current_level)
	current_level.queue_free()
	add_child(newLevel)
	
	print(current_level)
	print(next_level_number)
	print(next_level_path)
	print(newLevel)

func fade_out():
	$Camera/FadePlayer.play("Fade_out")
	$Camera/FadePlayer/Timer.start()

func _on_timer_timeout() -> void:
	$Camera/FadePlayer.play("Fade_in")
