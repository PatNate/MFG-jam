extends Area2D

@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var spikes_disabled = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		body.healthPoints -= 0.25
		get_tree().call_group("UI", "hurt")
		print(body.healthPoints)
		
		var knockback_direction = (body.global_position).normalized()
		body.apply_knockback(knockback_direction, 300.0)

func disable():
	if !spikes_disabled:
		animation_player.play("Spikes Retract")
		collision.disabled = true
		$DeactivatedTime.start()
		spikes_disabled = true

func enable():
	if spikes_disabled:
		animation_player.play("Spikes Extend")
		collision.disabled = false
		spikes_disabled = false

func _on_deactivated_time_timeout() -> void:
	enable()


func _on_button_pressed() -> void:
	if !spikes_disabled:
		get_tree().call_group("Traps", "disable")
	else:
		get_tree().call_group("Traps", "enable")
