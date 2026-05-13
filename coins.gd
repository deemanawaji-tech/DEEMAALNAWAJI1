extends Area2D

@onready var sound = $AudioStreamPlayer2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):

		#  زيادة الكوينز عند اللاعب
		if body.has_method("add_coin"):
			body.add_coin()

		#  صوت الكوين
		sound.play()

		#  نستنى الصوت يخلص
		await sound.finished

		#  حذف الكوين
		queue_free()# نحذف الكوين
