extends AnimatableBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var doors_open :bool = false

func _ready() -> void:
	$AnimationPlayer.play("Timer")

func open():
	if !doors_open:
		animation_player.play("Open")
		$OpenTime.start()
		doors_open = true

func close():
	if doors_open:
		animation_player.play("Close")
		doors_open = false

func _on_open_time_timeout() -> void:
	close()

func _on_button_pressed() -> void:
		if !doors_open:
			get_tree().call_group("Doors", "open")
		else:
			get_tree().call_group("Doors", "close")
