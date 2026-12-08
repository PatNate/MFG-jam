extends Area2D

@onready var collision: CollisionShape2D = $CollisionShape2D

var spikes_disabled = false


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		body.healthPoints -= 5
		print(body.healthPoints)

func disable():
	if !spikes_disabled:
		collision.disabled = true
		$DeactivatedTime.start()
		spikes_disabled = true

func enable():
	if spikes_disabled:
		collision.disabled = false
		spikes_disabled = false

func _on_deactivated_time_timeout() -> void:
	enable()
