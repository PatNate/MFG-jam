extends Control

@onready var health_bar: TextureProgressBar = $HealthBar
@onready var sugar_bar: TextureProgressBar = $SugarBar

var healthPoints = 6.0
var diabetesLevel = 0.0
var maxDiabetes = 5.0
var DiabetesCanHurt = true

func _process(delta: float) -> void:
	if diabetesLevel >= maxDiabetes:
		if DiabetesCanHurt:
			healthPoints -= 0.5
			DiabetesCanHurt = false
			$DiabetesHurt.start()
			
	#diabetesLevel = get_tree().call_group("Gramps" , "diabetes")

func _ready() -> void:
	update_bars()

func hurt():
	healthPoints -= 1.0
	update_bars()

func increase_diabetes():
	diabetesLevel += 0.5
	update_bars()


func decrease_diabetes():
	diabetesLevel -= 1.0
	update_bars()

func update_bars():
	health_bar.value = healthPoints
	sugar_bar.value = diabetesLevel


func _on_diabetes_hurt_timeout() -> void:
	DiabetesCanHurt = true
	update_bars()
