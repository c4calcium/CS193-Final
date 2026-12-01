extends CharacterBody2D

@export var speed = 400
@onready var sprite = $Sprite2D
<<<<<<< Updated upstream:game/scripts/wheatley.gd
var coins = 0
=======
@onready var coinLabel = $CanvasLayer/coinLabel
var coins = Global.coins
>>>>>>> Stashed changes:game/scripts/player.gd

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	if (input_direction.x > 0):
		sprite.flip_h = false
	elif (input_direction.x < 0):
		sprite.flip_h = true

func _physics_process(delta):
	get_input()
	move_and_slide()
<<<<<<< Updated upstream:game/scripts/wheatley.gd
=======

func coinGot():
	coins += 1
	coinLabel.text = "    s: " + str(coins)

func _ready() -> void:
	coinLabel.text = "    s: " + str(coins)
>>>>>>> Stashed changes:game/scripts/player.gd
