extends Control

@onready var credits_player: AnimationPlayer = $Credits/CreditsPlayer
@onready var credits_timer: Timer = $Credits/CreditsTimer

@onready var fade_player: AnimationPlayer = $Camera/FadePlayer

var playing_credits = false
var credits_counter = 0
var default_credits_time = 120.0
var no_more_credits_time = 19.03

var pannel = 2

func _ready() -> void:
	$Intro.show()

func _on_play_button_pressed() -> void:
	$FadeWait.start()
	fade_player.play("Fade_out")

func _on_texture_button_pressed() -> void:
	print(credits_counter)
	if !playing_credits:
		credits_counter += 1
		playing_credits = true
		if credits_counter == 11:
			no_more_credits()
		else:
			default_credits()

func _on_fade_wait_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_credits_finished() -> void:
	playing_credits = false

func default_credits():
	credits_player.play("credits")
	credits_timer.wait_time == default_credits_time
	credits_timer.start()
	$Credits/Images.show()
	$Credits/Default_credits_text.show()
	$Credits/Credits_fake.hide()

func no_more_credits():
	credits_timer.wait_time == no_more_credits_time
	credits_timer.start()
	credits_player.play("no_more_credits")
	$Credits/Images.hide()
	$Credits/Default_credits_text.hide()
	$Credits/Credits_fake.show()

func _on_button_pressed() -> void:
	if pannel <= 3:
		$Intro/Intro_cutscene.play("pannel " + str(pannel))
		print("switching to pannel " + str(pannel))
		pannel += 1
	else:
		$Intro.hide()
