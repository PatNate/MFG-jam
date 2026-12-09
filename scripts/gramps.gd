extends CharacterBody2D

@onready var animation: AnimationPlayer = $Animation

#raycasts
@onready var cast_up: RayCast2D = $RayCast_up
@onready var cast_down: RayCast2D = $RayCast_down
@onready var cast_left: RayCast2D = $RayCast_left
@onready var cast_right: RayCast2D = $RayCast_right


var speed = 20.0

const shuffleSpeed = 50.0
const runSpeed = 60.0

var diabetesLevel = 0.0

var healthPoints = 100.0 #someone (PatNate/Tetra) needs to add dying at some point

var nearestFood: Node

#states
var isWandering :bool = false
var isExcited :bool = false
var isEating :bool = false
var isSniffing :bool = false

func _ready() -> void:
	animation.play("idle")

func _process(delta: float) -> void:
	if velocity == Vector2(0, 0) and !isEating:
		animation.play("idle")
		animation.speed_scale = 1
	elif velocity != Vector2(0, 0) and !isExcited:
		animation.play("walk")
		animation.speed_scale = 1
	elif velocity != Vector2(0, 0) and isExcited:
		animation.play("walk")
		animation.speed_scale = 2
		
	if velocity.x > 0:
		$Sprite.flip_h = false
		$Sprite.offset.x = 4
	elif velocity.x < 0:
		$Sprite.flip_h = true
		$Sprite.offset.x = -4

func _physics_process(delta: float) -> void:
	#var direction = Input.get_vector("left", "right", "up", "down")
	#velocity = direction * speed
	$DebugLabel.text = "Wandering: " + var_to_str(isWandering) + "\n Excited: " + var_to_str(isExcited) + "\n Eating: " + var_to_str(isEating)

	if isEating:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isSniffing:
		speed = 0
		velocity = Vector2.ZERO
		isExcited = false
	elif isExcited:
		speed = runSpeed
		isWandering = false
		if nearestFood != null:
			$Navigation.target_position = nearestFood.global_position
		#velocity = global_position.direction_to(nearestFood.global_position) * speed
		velocity = velocity.lerp(global_position.direction_to($Navigation.get_next_path_position()) * speed, delta)
	elif isWandering:
		speed = shuffleSpeed
	
	
	if $SurroundEdiblesDetector.get_overlapping_areas().is_empty() == false and !isEating:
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
			
		
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	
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
	var surroundingPies :Array = []
	var currShortestDistance = INF
	
	if surroundingFood.is_empty() == false:
		for i in surroundingFood:
			$EdiblesDetector.look_at(i.global_position)
			$EdiblesDetector.force_raycast_update()
			if $EdiblesDetector.is_colliding():
				if $EdiblesDetector.get_collider() != null:
					if $EdiblesDetector.get_collider().is_in_group("Sweets"):
						visibleSurroundingSweets.append(i)
						isExcited = true
			if i.is_in_group("Pies"):
				surroundingPies.append(i)
				isExcited = true
		if visibleSurroundingSweets.is_empty() and surroundingPies.is_empty():
			isExcited = false
		
		for i in surroundingPies:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i
		
		for i in visibleSurroundingSweets:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i

func _on_wander_timer_timeout() -> void:
	var randDirection = randi_range(0 , 3)
	const UP = 0
	const RIGHT = 1
	const DOWN = 2
	const LEFT = 3
	if !isExcited and !isEating:
		if isWandering:
			$WanderTimer.wait_time = randf_range(1 , 2)
			velocity = Vector2.ZERO
			isWandering = false
			return
		elif !isWandering:
			$WanderTimer.wait_time = randf_range(7 , 15)
			match randDirection:
				UP:
					velocity = Vector2(0 , -speed)
				RIGHT:
					velocity = Vector2(speed , 0)
				DOWN:
					velocity = Vector2(0 , speed)
				LEFT:
					velocity = Vector2(-speed , 0)
			isWandering = true
			return
	


func _on_eating_timer_timeout() -> void:
	isEating = false

func _on_collectibles_detector_area_entered(area: Area2D) -> void:
	if area.is_in_group("Edibles"):
		isExcited = false
		isEating = true
		isSniffing = false
		$SniffTimer.stop()
		$StopSniffing.stop()
		velocity = Vector2.ZERO
		$EatingTimer.start()


func _on_sniff_timer_timeout() -> void:
	isSniffing = true
	$StopSniffing.start()


func _on_stop_sniffing_timeout() -> void:
	isSniffing = false
