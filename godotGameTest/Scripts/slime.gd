extends CharacterBody2D

@onready var player = $"../Player"



var health = 2
var speed = 200

func _ready():
	$".".play_default()

func _physics_process(delta):
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()

func take_damage():
	health -= 1 + get_node("/root/Game").damageModifier
	$".".play_hurt()
	if health <= 0:
		get_node("/root/Game").score += 100
		var healSpawn = randi_range(0,100)
		if healSpawn >= 95:
			var healing = preload("res://Scenes/healing.tscn").instantiate()
			healing.global_position = global_position
			get_node("/root/Game").add_child(healing)
		queue_free()

func play_default():
	$AnimatedSprite2D.play("default")

func play_hurt():
	$AnimatedSprite2D.play("hurt")



func _on_animated_sprite_2d_animation_finished():
	$AnimatedSprite2D.play("default")


