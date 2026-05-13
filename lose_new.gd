extends Control

@onready var status_label = $Label
@onready var restart_btn = $TextureButton
@onready var next_level_btn = $TextureButton2

func _ready():
	self.hide()
	# مهم جداً: اجعل خيار Process Mode للعقدة "Always" من الـ Inspector 
	# عشان الأزرار تشتغل حتى لو اللعبة متوقفة (Paused)

# دالة تُستدعى عند الخسارة (من سكربت اللاعب مثلاً)
func lose_game():
	self.show()
	status_label.text = "للأسف.. خسرت!"
	next_level_btn.hide() # إخفاء زر المرحلة التالية لأنك خسرت
	get_tree().paused = true

# دالة تُستدعى عند الفوز (من سكربت العلم / finishline)
func win_game():
	self.show()
	status_label.text = "كفووو.. مبروك الفوز!"
	next_level_btn.show() # إظهار زر المرحلة التالية
	get_tree().paused = true

# زر إعادة المرحلة (TextureButton)
func _on_texture_button_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

# زر المرحلة الثانية (TextureButton2)
func _on_texture_button_2_pressed():
	get_tree().paused = false
	# حط مسار المرحلة الثانية تبعتك هون
	get_tree().change_scene_to_file("res://world02.tscn")
	
