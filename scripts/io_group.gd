extends Node2D

signal calc_pressed


func _on_calc_pressed():
	emit_signal("calc_pressed")


func _on_button_copy_1_pressed():
	DisplayServer.clipboard_set($Output1/OutputValue.text)
	$Output2/LabelCopy.hide()
	$Output1/LabelCopy.show()


func _on_button_copy_2_pressed():
	DisplayServer.clipboard_set($Output2/OutputValue.text)
	$Output1/LabelCopy.hide()
	$Output2/LabelCopy.show()
