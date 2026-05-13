extends Node2D

# تأكد إن الاسم في قائمة العقد (Scene) هو TimerLabel وموجود داخل CanvasLayer
@onready var timer_display = find_child("TimerLabel", true, false) 

var time_left = 60 # الوقت بالثواني

func _ready():
	# إنشاء الـ Timer اللي بيحسب الثواني
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 1.0
	timer.timeout.connect(_on_timer_timeout) # طريقة الربط الأحدث في جودو 4
	timer.start()
	
	update_timer_ui()

func _on_timer_timeout():
	if time_left > 0:
		time_left -= 1
		update_timer_ui()
	else:
		# لما يخلص الوقت بنادي دالة الخسارة
		trigger_lose()

func update_timer_ui():
	if timer_display:
		var mins = time_left / 60
		var secs = time_left % 60
		timer_display.text = "الوقت المتبقي: %02d:%02d" % [mins, secs]

func trigger_lose():
	# البحث عن شاشة "lose new" اللي بالصور
	var ui = find_child("lose new", true, false)
	
	if ui:
		print("انتهى الوقت.. إظهار شاشة الخسارة")
		ui.lose_game() # هاي بتنادي الدالة اللي بتعمل show() وتوقف اللعبة
	else:
		print("لم أجد شاشة lose new، جاري تحويل المشهد")
		get_tree().change_scene_to_file("res://lose_new.tscn")
