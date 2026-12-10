extends Control

@onready var health_bar: TextureProgressBar = $HealthBar
var healthPoints = 6.0

func _ready() -> void:
	update_health_bar()

func hurt_spikes():
	healthPoints -= 0.25
	update_health_bar()

func hurt():
	healthPoints -= 1.0
	update_health_bar()

func update_health_bar():
	health_bar.value = healthPoints
