extends Area2D

@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var spikes_disabled = false
var can_hurt = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		if can_hurt:
			can_hurt = true
			$HurtCooldown.start()
			body.healthPoints -= 1.0
			get_tree().call_group("UI", "hurt")
			get_tree().call_group("Gramps", "hurt")
			print(body.healthPoints)
			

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


func _on_hurt_cooldown_timeout() -> void:
	can_hurt = false
