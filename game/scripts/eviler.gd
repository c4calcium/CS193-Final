extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")
@export var speed = 800

func _process(delta: float) -> void:
	if player:
		move(delta)

func move(delta: float) -> void:
	if global_position.x < player.global_position.x:
		global_position.x += speed * delta
	else:
		global_position.x -= speed * delta
		
	if global_position.y < player.global_position.y:
		global_position.y += speed * delta
	else:
		global_position.y -= speed * delta


func _on_enemy_body_entered(body: Node2D) -> void:
	if (body.name == "player"):
		get_tree().change_scene_to_file("res://scenes/death.tscn")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if (area.name == "sword"):
		if (area.get_parent().attacking == true):
			queue_free()
