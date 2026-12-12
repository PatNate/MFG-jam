extends MovableObject

func _on_gramps_detector_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		body.diabetesLevel -= 1.0
		$DespawnTimer.start()
		queue_free()

func _on_despawn_timer_timeout() -> void:
	get_tree().call_group("UI", "decrease_diabetes")
