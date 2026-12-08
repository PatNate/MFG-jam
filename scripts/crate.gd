class_name MovableObject
extends CharacterBody2D

func _physics_process(_delta: float) -> void:
	if move_and_slide():
		resolve_collisions()

func apply_impact(impact_velocity: Vector2) -> void:
	velocity = impact_velocity

func resolve_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider() as MovableObject
		if body:
			body.apply_impact(velocity)
		else:
			velocity -= velocity.project(collision.get_normal())
