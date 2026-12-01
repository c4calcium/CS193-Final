extends Area2D

@onready var talking = $talking
@onready var text = $talking/text
@onready var choice1 = $talking/choice1
@onready var choice2 = $talking/choice2
@onready var NPCname = $talking/name
@onready var player = get_tree().get_first_node_in_group("player")
var buying = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if (body.name == "player"):
		talking.visible = true
		if (body.coins > 2 and NPCname.text == "joey"):
			var barrier = $barrier/barrier
			barrier.set_deferred("disabled", true)


func _on_body_exited(body: Node2D) -> void:
	if (body.name == "player"):
		talking.visible = false


func _on_choice_1_pressed() -> void:
	if (NPCname.text == "gerald"):
		if (buying == false):
			text.text = "i can upgrade your sword for 3 coins"
			choice1.text = "Purchase"
			choice2.text = "No thanks"
			buying = true
		else:
			if (player.coins > 2):
				text.text = "perfect"
				choice1.disabled = true
				player.buyWeapon()
			else:
				text.text = "you don't have enough coins, sorry"
	else:
		text.text = "you need 3 coins"


func _on_choice_2_pressed() -> void:
	if (NPCname.text == "gerald"):
		if (buying == false):
			text.text = ":("
		else:
			text.text = "okay"
	else:
		text.text = "ok"
