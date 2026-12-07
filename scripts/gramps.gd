extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

#raycasts
@onready var cast_up: RayCast2D = $RayCast_up
@onready var cast_down: RayCast2D = $RayCast_down
@onready var cast_left: RayCast2D = $RayCast_left
@onready var cast_right: RayCast2D = $RayCast_right



var speed = 20.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	sprite.play("Idle")
	
func _process(delta: float) -> void:
	if velocity == Vector2(0, 0):
		$Animation.play("idle")

func _physics_process(delta: float) -> void:
	#tetra pls make it so that when hit wall he go different direction or something idk
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed

	move_and_slide()
