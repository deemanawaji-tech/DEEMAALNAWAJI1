extends CharacterBody2D

const SPEED = 100
var direction = 1

@export var min_x: float = 100
@export var max_x: float = 400

func _physics_process(delta):

	velocity.x = SPEED * direction

	if position.x >= max_x:
		direction = -1
	elif position.x <= min_x:
		direction = 1

	move_and_slide()

	if has_node("AnimatedSprite2D"):
		$AnimatedSprite2D.flip_h = direction == -1
		$AnimatedSprite2D.play("run")

#  عند لمس اللاعب
func _on_hitbox_body_entered(body):

	if body.is_in_group("player"):

		# ينقص روح من اللاعب
		body.lives -= 1

		print("Lives:", body.lives)

		# إذا خلصت الأرواح يعيد المرحلة
		if body.lives <= 0:
			get_tree().reload_current_scene()
			
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "playar": 
		print("اللاعب خسر!")
		get_tree().reload_current_scene()
