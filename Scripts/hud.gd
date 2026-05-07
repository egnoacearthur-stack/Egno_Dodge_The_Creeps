extends CanvasLayer

signal start_game

func show_message(text, use_timer = true):
	$Message.text = text
	$Message.show()
	
	if use_timer:
		$MessageTimer.start()
	
func show_game_over():
	show_message("Game Over")
	await $MessageTimer.timeout
	
	$HighScoreLabel.show()
	$Message.text = "Dodge the Creeps!"
	$Message.show()
	
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	
func update_score(score):
	$ScoreLabel.text = str(score)
	
func update_high_score(high_score):
	$HighScoreLabel.text = "Best: " + str(high_score)
	$HighScoreLabel.show()
	
func _on_start_button_pressed():
	$HighScoreLabel.hide()
	$StartButton.hide()
	start_game.emit()
	
func _on_message_timer_timeout():
	$Message.hide()
	
