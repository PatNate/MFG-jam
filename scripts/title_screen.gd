extends Control

@onready var credits_player: AnimationPlayer = $Credits/CreditsPlayer
@onready var credits_timer: Timer = $Credits/CreditsTimer

@onready var fade_player: AnimationPlayer = $Camera/FadePlayer

var playing_credits = false
var credits_counter = 0
var default_credits_time = 31.0
var no_more_credits_time = 19.03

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
	for i in [$"0",$"2",$"3",$"4",$"5",$"6",$"7",$"8",$"9",$"10"]:
		pass
	credits_player.play("credits")
	credits_timer.wait_time == default_credits_time
	credits_timer.start()
	$Credits/Images.show()
	$Credits/Label.text = "

[font_size=512]CREDITS[/font_size]


[b]Devs[/b] 


PatNate

Tetra


[b]Ideas[/b] 


NeoKnight

PatNate

Twaz

Tetra

Appletar


[b]Art[/b] 


Twaz

Appletar


[b]Testing[/b] 


Appletar

PatNate

Tetra


[b]SFX/Music[/b] 


Twaz


And now for some random 
screenshots from our dev discord server"

func no_more_credits():
	credits_timer.wait_time == no_more_credits_time
	credits_timer.start()
	credits_player.play("no_more_credits")
	$Credits/Images.hide()
	$Credits/Label.text = "
	
	
	
	
	
	You dont need to see the credits again
	
	for you have already seen them 10 whole times
	
	you know what role PatNate played and how Tetra is to blame for the missing UI buttons
	
	and about the increased efficiency of our team
	
	
	
	
	if you really want though you can watch them again i don't actually care lol
	"
