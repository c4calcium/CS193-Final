extends Node2D

@onready var sprite = $enemy/Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_enemy_body_entered(body: Node2D) -> void:
	if (body.name == "player"):
		get_tree().change_scene_to_file("res://scenes/death.tscn")


func _on_hitbox_area_entered(area: Area2D) -> void:
	if (area.name == "sword"):
		sprite.flip_v = true
		if (area.get_parent().attacking == true):
			queue_free()
