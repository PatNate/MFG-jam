extends AnimatableBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var doors_open :bool = false

func open():
	if !doors_open:
		animation_player.play("Open")
		$OpenTime.start()
		close()
		doors_open = true

func close():
	if doors_open:
		animation_player.play("Close")
		doors_open = false

func _on_open_time_timeout() -> void:
	close()
