extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_open_doors_button_pressed() -> void:
	get_tree().call_group("Doors", "open")
	print("Pressed Open Doors")

func _on_close_doors_button_pressed() -> void:
	get_tree().call_group("Doors", "close")
	print("Pressed Close Doors")

func _on_disable_traps_pressed() -> void:
	get_tree().call_group("Traps", "disable")
	print("Pressed Disable Traps")
