extends Control

@onready var health_bar: TextureProgressBar = $HealthBar
var healthPoints = 90.0

func _ready() -> void:
	update_health_bar()

func _on_open_doors_button_pressed() -> void:
	get_tree().call_group("Doors", "open")
	print("Pressed Open Doors")

func _on_close_doors_button_pressed() -> void:
	get_tree().call_group("Doors", "close")
	print("Pressed Close Doors")

func _on_disable_traps_pressed() -> void:
	get_tree().call_group("Traps", "disable")
	print("Pressed Disable Traps")

func hurt_spikes():
	healthPoints -= 1.0 #half of what i want it to be (15.0) because gramps often hits 2 spike hitboxes
	update_health_bar()

func hurt():
	healthPoints -= 15.0
	update_health_bar()

func update_health_bar():
	health_bar.value = healthPoints
	print_hearts()

func print_hearts():
	print(healthPoints)
	if healthPoints == 90.0:
		print("hearts = 3.0")
	elif healthPoints == 75.0:
		print("hearts = 2.5")
	elif healthPoints == 60.0:
		print("hearts = 2.0")
	elif healthPoints == 45.0:
		print("hearts = 1.5")
	elif healthPoints == 30.0:
		print("hearts = 1.0")
	elif healthPoints == 15.0:
		print("hearts = 0.5")
	elif healthPoints == 0.0:
		print("hearts = 0")
