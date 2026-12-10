extends Control

@onready var credits_player: AnimationPlayer = $Credits/CreditsPlayer
@onready var credits_timer: Timer = $Credits/CreditsTimer

var playing_credits = false
var credits_counter = 10

func _on_texture_button_pressed() -> void:
	print(credits_counter)
	if !playing_credits:
		if credits_counter == 10:
			no_more_credits()
			credits_player.play("no_credits")
			credits_counter += 1
			pass
		credits_player.play("credits")
		playing_credits = true
		credits_timer.start()
		credits_counter += 1
		
	else:
		pass

func _on_credits_finished() -> void:
	playing_credits = false

func no_more_credits():
	$Credits/Label.text = "You dont need to see the credits again
	
	for you have already seen them 10 whole times
	
	you know what role PatNate played and how Tetra is to blame for the missing buttons
	
	
	
	"
