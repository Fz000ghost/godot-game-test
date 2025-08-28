extends Node2D

const bullet_scene = preload("res://Scenes/enemy_bullet.tscn")
@onready var shoot_timer = $ShootTimer
@onready var rotater = $Rotater

const rotate_speed = 3
const shootTimer_WaitTime = 5
const bulletStreamCount = 36
const radius = 100

func _ready():
	var step = 2 * PI / bulletStreamCount
	
	for i in range(bulletStreamCount):
		var spawnPoint = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawnPoint.position = pos
		spawnPoint.rotation = pos.angle()
		rotater.add_child(spawnPoint)
		
	shoot_timer.wait_time = shootTimer_WaitTime
	shoot_timer.start()
	
func _process(delta):
	var new_rotation = rotater.rotation_degrees + rotate_speed * delta
	rotater.rotation_degrees = fmod(new_rotation, 360)

func _on_shoot_timer_timeout():
	for s in rotater.get_children():
		var bullet = bullet_scene.instantiate()
		get_tree().root.add_child(bullet)
		bullet.position = s.global_position
		bullet.rotation = s.global_rotation
