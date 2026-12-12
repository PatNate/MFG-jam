extends MovableObject


func _on_edibles_body_entered(body: Node2D) -> void:
	if body.is_in_group("Gramps"):
		if self.is_in_group("Sweets"):
			body.diabetesLevel += 0.5
		elif self.is_in_group("Pies"):
			body.diabetesLevel += 1.0
		$DespawnTimer.start()

func _on_despawn_timer_timeout() -> void:
	if self.is_in_group("Potion"):
		get_tree().call_group("Gramps", "de_age")
		print("drank pot")
	elif self.is_in_group("Sweets") or self.is_in_group("Pies"):
		get_tree().call_group("UI", "increase_diabetes")
	queue_free()
