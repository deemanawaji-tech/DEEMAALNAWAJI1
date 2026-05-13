extends Area2D

func _on_body_entered(body):
	print("في شي دخل")

	if body.is_in_group("player"):
		print("اللاعب لمس العلم")
		
		# البحث عن العقدة بالاسم الصحيح اللي بالصورة "lose new"
		# جربنا نبحث عنها في المشهد الحالي
		var ui = get_tree().current_scene.find_child("lose new", true, false)

		print("نتيجة البحث عن UI: ", ui)

		if ui:
			# بننادي دالة الفوز اللي ضفناها في سكربت الـ lose_new
			if ui.has_method("win_game"):
				ui.win_game()
			else:
				print("خطأ: دالة win_game مش موجودة داخل السكربت.. تأكد إنك ضفتها")
		else:
			# إذا طبع لك هاي، يعني لسه الاسم مش مطابق 100%
			print("خطأ: لم أجد عقدة اسمها lose new.. تأكد من الفراغ والحروف")
