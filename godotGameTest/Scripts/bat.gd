extends CharacterBody2D

@onready var player = $"../Player"

var speed = 100
var health = 5

func _physics_process(delta):
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()

func take_damage():
	health -= 1 + get_node("/root/Game").damageModifier
	if health <= 0:
		get_node("/root/Game").score += 200
		var healSpawn = randi_range(0,100)
		if healSpawn >= 75:
			var healing = preload("res://Scenes/healing.tscn").instantiate()
			healing.global_position = global_position
			get_node("/root/Game").add_child(healing)
		queue_free()
