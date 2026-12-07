extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

#raycasts
@onready var cast_up: RayCast2D = $RayCast_up
@onready var cast_down: RayCast2D = $RayCast_down
@onready var cast_left: RayCast2D = $RayCast_left
@onready var cast_right: RayCast2D = $RayCast_right



var speed = 20.0
const JUMP_VELOCITY = -400.0


var nearestFood: Node = null

#states
var isWandering :bool = false
var isExcited :bool = false
var isEating :bool = false

func _ready() -> void:
	sprite.play("Idle")
	
func _process(delta: float) -> void:
	if velocity == Vector2(0, 0):
		$Animation.play("idle")

func _physics_process(delta: float) -> void:
	#tetra pls make it so that when hit wall he go different direction or something idk
	#var direction = Input.get_vector("left", "right", "up", "down")
	#velocity = direction * speed

	move_and_slide()
	
	if $SurroundEdiblesDetector.get_overlapping_areas().is_empty() == false:
		findNearestFood()
		$EdiblesDetector.look_at(nearestFood.global_position)


func findNearestFood():
	var surroundingFood :Array = $SurroundEdiblesDetector.get_overlapping_areas()
	var currShortestDistance = INF
	
	if surroundingFood.is_empty() == false:
		for i in surroundingFood:
			if global_position.distance_squared_to(i.global_position) < currShortestDistance:
				currShortestDistance = global_position.distance_squared_to(i.global_position)
				nearestFood = i

func _on_wander_timer_timeout() -> void:
	var randDirection = randi_range(0 , 3)
	const UP = 0
	const RIGHT = 1
	const DOWN = 2
	const LEFT = 3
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
	
