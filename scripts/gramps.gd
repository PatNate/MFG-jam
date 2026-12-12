extends CharacterBody2D

@onready var animation: AnimationPlayer = $Animation

var speed = 20.0

const shuffleSpeed = 20.0
const runSpeed = 80.0

var diabetesLevel = 0.0
var maxDiabetes = 5.0
var DiabetesCanHurt = true

var healthPoints = 6.0

var nearestFood: Node
var threat :Node

var age :int = 111

#states
var isDe_aging :bool = false
var isWandering :bool = false
var isExcited :bool = false
var isEating :bool = false
var isSniffing :bool = false
var isShot :bool = false
var isDead :bool = false
var isHurt :bool = false
var isAngy :bool = false
@export var isAttack :bool = false

func _ready() -> void:
	animation.play("idle")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("test button"):
		de_age()
	if velocity == Vector2(0, 0) and !isEating and !isShot and !isSniffing and !isDead and !isHurt and !isAttack and !isDe_aging:
		animation.play("idle")
	elif isDead:
		animation.play("die")
	elif isHurt:
		animation.play("hurt")
	elif isAttack:
		animation.play("bonk")
	elif threat != null:
		animation.play("scared")
	elif isShot:
		animation.play("shot")
	elif isEating:
		animation.play("eat")
	elif isAngy:
		animation.play("scared")
	elif isSniffing:
		animation.play("sniff")
	elif isDe_aging:
		animation.play("de_age")
	elif velocity != Vector2(0, 0) and !isExcited:
		animation.play("walk")
	elif velocity != Vector2(0, 0) and isExcited:
		animation.play("excited")
		
	if velocity.x > 0:
		$Sprite.flip_h = false
		$Sprite.offset.x = 4
	elif velocity.x < 0:
		$Sprite.flip_h = true
		$Sprite.offset.x = -4

func _physics_process(delta: float) -> void:
	$debug/DebugLabel.text = "Wandering: " + var_to_str(isWandering) + "\n Excited: " + var_to_str(isExcited) + "\n Eating: " + var_to_str(isEating) + "\n Sniffing: " + var_to_str(isSniffing) + "\n Diabetes Lv: " + var_to_str(diabetesLevel)

	if diabetesLevel >= maxDiabetes:
		if DiabetesCanHurt:
			healthPoints -= 0.5
			DiabetesCanHurt = false
			$DiabetesHurt.start()
			hurt()

	if healthPoints <= 0.0:
		die()

	if isEating:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isShot:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isDead:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isHurt:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isAttack:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isAngy:
		isSniffing = false
		speed = runSpeed
		if nearestFood != null:
			$Navigation.target_position = nearestFood.global_position
			velocity = global_position.direction_to($Navigation.get_next_path_position()) * speed
			
	elif isSniffing:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif threat != null:
		speed = runSpeed
		velocity = speed * global_position.direction_to(threat.global_position)
	elif isExcited:
		speed = runSpeed
		#isWandering = false
		if nearestFood != null:
			$Navigation.target_position = nearestFood.global_position
			velocity = global_position.direction_to($Navigation.get_next_path_position()) * speed
		#velocity = velocity.lerp(global_position.direction_to($Navigation.get_next_path_position()) * speed, delta)
	elif isWandering:
		speed = shuffleSpeed
		if $Navigation.distance_to_target() > $Navigation.target_desired_distance:
			velocity = global_position.direction_to($Navigation.get_next_path_position()) * speed
		else:
			isWandering = false
	elif !isWandering:
		velocity = Vector2.ZERO
		
	
	
	if $SurroundEdiblesDetector.get_overlapping_areas().is_empty() == false and !isEating and !isShot:
		findNearestFood()
		
		if nearestFood != null:
			$EdiblesDetector.look_at(nearestFood.global_position)
			
			if nearestFood.is_in_group("Pies"):
				if $SniffTimer.is_stopped():
					$SniffTimer.start()
		
		'''if $EdiblesDetector.is_colliding():
			print($EdiblesDetector.get_collider())
			if $EdiblesDetector.get_collider() != null:
				if $EdiblesDetector.get_collider().is_in_group("Sweets"):
					isExcited = true
					isWandering = false'''
			
	if isAttack:
		isExcited = false
	
	if move_and_slide():
		resolve_collisions()

func resolve_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider() as MovableObject
		if body:
			body.apply_impact(velocity)

func findNearestFood():
	var surroundingFood :Array = $SurroundEdiblesDetector.get_overlapping_areas()
	var visibleSurroundingSweets :Array = []
	var visibleSurroundingEnemies :Array = []
	var visibleSurroundingEnemiesDanger :Array = []
	var surroundingPies :Array = []
	var currShortestDistance = INF
	var runAwayDist = 64
	
	if surroundingFood.is_empty() == false:
		for i in surroundingFood:
			$EdiblesDetector.look_at(i.global_position)
			$EdiblesDetector.force_raycast_update()
			if $EdiblesDetector.is_colliding():
				if $EdiblesDetector.get_collider() != null:
					if $EdiblesDetector.get_collider().is_in_group("Sweets"):
						visibleSurroundingSweets.append(i)
						isExcited = true
						isWandering = false
			if i.is_in_group("Pies"):
				surroundingPies.append(i)
				isExcited = true
				isWandering = false
				
		for i in surroundingFood:
			$EdiblesDetector.look_at(i.global_position)
			$EdiblesDetector.force_raycast_update()
			if $EdiblesDetector.is_colliding():
				if $EdiblesDetector.get_collider() != null:
					if $EdiblesDetector.get_collider().is_in_group("Enemies"):
						if $EdiblesDetector.get_collider().get_parent().isIsolated:
							visibleSurroundingEnemies.append(i)
							isAngy = true
						else:
							visibleSurroundingEnemiesDanger.append(i)
		
		if visibleSurroundingSweets.is_empty() and surroundingPies.is_empty():
			isExcited = false
			
		if visibleSurroundingEnemiesDanger.is_empty():
			threat = null
			
		if visibleSurroundingEnemies.is_empty():
			isAngy = false
		
		for i in surroundingPies:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i
		
		for i in visibleSurroundingSweets:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i
				
		for i in visibleSurroundingEnemiesDanger:
			if global_position.distance_squared_to(i.global_position) < runAwayDist:
				threat = i
		
		for i in visibleSurroundingEnemies:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i

func _on_wander_timer_timeout() -> void:
	var randPos :Vector2
	randPos.x = randf_range(global_position.x + 60, global_position.x - 60)
	randPos.y = randf_range(global_position.y + 60, global_position.y - 60)
	if !isExcited and !isEating and !isWandering and !isShot:
		isWandering = true
		$WanderTimer.wait_time = randf_range(5 , 10)
		$Navigation.target_position = randPos
	elif isWandering:
		isWandering = false
		velocity = Vector2.ZERO
		$WanderTimer.wait_time = randf_range(1 , 3)

func _on_eating_timer_timeout() -> void:
	isEating = false
	isSniffing = false
	$SniffTimer.stop()
	$StopSniffing.stop()

func _on_collectibles_detector_area_entered(area: Area2D) -> void:
	if area.is_in_group("Edibles"):
		$Navigation.target_position = global_position
		isExcited = false
		isSniffing = false
		$SniffTimer.stop()
		$StopSniffing.stop()
		velocity = Vector2.ZERO
		if !area.is_in_group("Insulin"):
			$EatingTimer.start()
			isEating = true
		elif area.is_in_group("Insulin"):
			$ShotTimer.start()
			isShot = true


func _on_sniff_timer_timeout() -> void:
	isSniffing = true
	$StopSniffing.start()

func _on_stop_sniffing_timeout() -> void:
	isSniffing = false

func step_sound():
	$Step.play()

func die():
	if $DeathTimer.is_stopped():
		$DeathTimer.start()
	isDead = true

func _on_diabetes_hurt_timeout() -> void:
	DiabetesCanHurt = true

func hurt():
	$HurtTimer.start()
	isHurt = true

func _on_death_timer_timeout() -> void:
	get_tree().reload_current_scene()

func _on_shot_timer_timeout() -> void:
	isShot = false

func _on_hurt_timer_timeout() -> void:
	isHurt = false

func _on_enemy_detector_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemies"):
		if area.get_parent().isIsolated:
			isAttack = true

func level_end():
	if nearestFood == null:
		get_tree().call_group("Level", "change_level")

func diabetes() -> float:
	return diabetesLevel

func de_age():
	$De_age/age.show()
	velocity = Vector2.ZERO
	isDe_aging = true
	$De_age/de_ageTimer.start()

func _on_de_age_timer_timeout() -> void:
	if age > 11:
		age -= 1
		$De_age/age.text = str(age)
		velocity = Vector2.ZERO
	if age == 11:
		$"..".fade_out()
		$De_age/de_ageTimer.stop()
		$De_age/wait.start()

func _on_wait_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/end.tscn")
