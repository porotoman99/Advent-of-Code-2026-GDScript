extends Node2D


func open_day(day_scene):
	$Buttons.hide()
	$ButtonExit.hide()
	$ButtonClose.show()
	$DayContainer.add_child(day_scene)
	$DayContainer.show()



func _on_button_close_pressed():
	$DayContainer.get_children()[0].queue_free()
	$Buttons.show()
	$ButtonClose.hide()
	$DayContainer.hide()
	$ButtonExit.show()


func _on_button_exit_pressed():
	get_tree().quit()

func _on_button_day_01_pressed():
	var day_scene = ResourceLoader.load("res://scenes/day_01.tscn").instantiate()
	open_day(day_scene)

func _on_button_day_02_pressed():
	var day_scene = ResourceLoader.load("res://scenes/day_02.tscn").instantiate()
	open_day(day_scene)
