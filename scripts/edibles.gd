extends MovableObject



func _on_sweet_body_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		body.diabetesLevel += 0.5
		$DespawnTimer.start()
		


func _on_despawn_timer_timeout() -> void:
	queue_free()
