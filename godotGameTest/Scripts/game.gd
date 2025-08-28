extends Node2D

var score = 0
var damageModifier = 0


func _physics_process(delta):
	$UI/ColorRect/Label.text = str(score)
	print(damageModifier)
	level_up()
	if Input.is_action_just_released("Pause") == true and get_tree().paused == false:
		get_tree().paused = true
		$Pause.visible = true
	elif Input.is_action_just_released("Pause") == true and get_tree().paused == true:
		get_tree().paused = false
		$Pause.visible = false
	
func spawn_slime():
	var new_slime = preload("res://Scenes/slime.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_slime.global_position = %PathFollow2D.global_position
	add_child(new_slime)
	
func spawn_bat():
	var new_bat = preload("res://Scenes/bat.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_bat.global_position = %PathFollow2D.global_position
	add_child(new_bat)

func level_up():
	if score == 1000 and damageModifier == 0 || score == 5000 and damageModifier == 1:
		damageModifier = damageModifier + 1

func _on_timer_timeout():
	var spawnType = randi_range(0,100)
	if spawnType >= 95:
		spawn_bat()
	else:
		spawn_slime()


func _on_player_health_depleted():
	%GameOver.visible = true
	get_tree().paused = true




func _on_retry_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_quit_pressed():
	get_tree().quit()


func _on_resume_pressed():
	get_tree().paused = false
	$Pause.visible = false
