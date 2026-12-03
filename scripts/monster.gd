extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@export var speed = 350.0
@export var attack_range = 100.0
var can_attack = true
@onready var atk_cooldown = $monster_atk_cooldown

#func _ready():
	#pass

func _physics_process(delta):
	if PlayerVar.player == null:
		return
	var distance = global_position.distance_to(PlayerVar.player.global_position)

	if distance > attack_range:
		anim.play("walk")
		var direction = (PlayerVar.player.global_position - global_position).normalized()
		velocity = direction * speed
	else:
		anim.play("attack")
		velocity = Vector2.ZERO
		attack()
	move_and_slide()
	look_at(PlayerVar.player.global_position)
	rotation -= deg_to_rad(90)

func attack():
	if PlayerVar.player.health >= 1:
		if can_attack == true:
			PlayerVar.player.take_damage(1)
			can_attack = false
			atk_cooldown.start()
	else:
		pass

func _on_monster_atk_cooldown_timeout() -> void:
	can_attack = true
