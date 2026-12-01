extends CharacterBody2D

@export var speed = 400
@onready var sprite = $Sprite2D
@onready var coinLabel = $CanvasLayer/coinLabel
@onready var weapon = $sword/wooden
@onready var cooldown = $sword/cooldown
@onready var swordCollision = $sword/swordHitbox
var coins = Global.coins
var attacking = false
var onCooldown = false

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	if (input_direction.x > 0):
		sprite.flip_h = false
	elif (input_direction.x < 0):
		sprite.flip_h = true
	if (Input.is_action_just_pressed("attack") and onCooldown == false):
		attack()

func _physics_process(delta):
	get_input()
	move_and_slide()
	if (attacking):
		weapon.rotation_degrees = 56.6
	else:
		weapon.rotation_degrees = 0

func coinGot():
	coins += 1
	coinLabel.text = "    s: " + str(coins)

func _ready() -> void:
	coinLabel.text = "    s: " + str(coins)
	swordCollision.disabled = true
	if (Global.weapon == "stone"):
		weapon.visible = false
		weapon = $sword/stone
		weapon.visible = true
	
func attack():
	onCooldown = true
	attacking = true
	swordCollision.disabled = false
	cooldown.start(0.5)


func _on_cooldown_timeout() -> void:
	onCooldown = false
	attacking = false
	swordCollision.disabled = true
	
func buyWeapon():
	coins = coins - 3
	weapon.visible = false
	weapon = $sword/stone
	weapon.visible = true
	coinLabel.text = "    s: " + str(coins)
	Global.weapon = "stone"
