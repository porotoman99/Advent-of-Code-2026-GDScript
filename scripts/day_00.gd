extends Node2D

const TIME_SCALE = 10.0


func _ready():
	pass


func _on_calc_pressed():
	if(len($IoGroup/InputValue.text) == 0):
		return
	$IoGroup/Output1/OutputValue.text = ""
	$IoGroup/Output2/OutputValue.text = ""
	$IoGroup/Output1/ButtonCopy.hide()
	$IoGroup/Output2/ButtonCopy.hide()
	$IoGroup/Output1/LabelCopy.hide()
	$IoGroup/Output2/LabelCopy.hide()
	$IoGroup/InputValue.editable = false
	$IoGroup/Calc.disabled = true
	$IoGroup/Calc.text = "Calculating..."
	var input_value : String
	input_value = $IoGroup/InputValue.text.strip_edges()
	var lines := input_value.split("\n")
	
	for i in range(len(lines)):
		if(i):
			$IoGroup/InputValue.set_line_background_color(i-1,Color(0.125, 0.125, 0.125, 1.0))
		$IoGroup/InputValue.set_line_background_color(i,Color(0.165, 0.165, 0.165, 1.0))
		$IoGroup/InputValue.scroll_vertical = i
		var line = lines[i]
		if(line == ""):
			continue
		await get_tree().create_timer(0.1 / TIME_SCALE).timeout
	$IoGroup/InputValue.set_line_background_color(len(lines)-1,Color(0.125, 0.125, 0.125, 1.0))
	
	var output_value = input_value
	var output_value_2 = input_value
	
	$IoGroup/Output1/OutputValue.text = str(output_value)
	$IoGroup/Output1/ButtonCopy.show()
	$IoGroup/Output2/OutputValue.text = str(output_value_2)
	$IoGroup/Output2/ButtonCopy.show()
	$IoGroup/InputValue.editable = true
	$IoGroup/Calc.disabled = false
	$IoGroup/Calc.text = "Calculate!"
