extends Node2D

const TIME_SCALE = 10.0
const RAINBOW = "roygbvroygbv"


func _on_calc_pressed():
	if(len($IoGroup/InputValue.text) == 0):
		return
	var current_position := "r"
	var distance_travelled := 0
	$Visualization/PathMask/Path.position.x = 0
	$Visualization/Robot/AnimationPlayer.play("tread_move")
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
	
	for i in range(len(input_value)):
		var waypoint = input_value[i]
		var start_position := RAINBOW.find(current_position)
		var next_position := RAINBOW.find(waypoint, start_position+1)
		var new_distance = next_position - start_position
		current_position = waypoint
		$Visualization/Robot.set_eye_color(waypoint)
		var tween = create_tween()
		var target_position = min(distance_travelled, (distance_travelled % 6) + 6) + new_distance
		distance_travelled += new_distance
		if($Visualization/PathMask/Path.position.x <= -864 * 2):
			$Visualization/PathMask/Path.position.x += 864
		tween.tween_property(
			$Visualization/PathMask/Path,
			"position",
			Vector2(target_position * -144, 0),
			(0.1 * new_distance) / TIME_SCALE
		)
		await get_tree().create_timer((0.1 * new_distance) / TIME_SCALE).timeout
	
	current_position = "r"
	var further_distance := 0
	for waypoint in "rvbgyo":
		var count = input_value.count(waypoint)
		if(count == 0):
			continue
		if(current_position != waypoint):
			var start_position := RAINBOW.find(current_position)
			var next_position := RAINBOW.find(waypoint, start_position+1)
			further_distance += (next_position - start_position)
			count -= 1
			current_position = waypoint
		further_distance += count * 6
	
	var output_value = str(distance_travelled)
	var output_value_2 = str(further_distance)
	
	$Visualization/Robot/AnimationPlayer.pause()
	$IoGroup/Output1/OutputValue.text = str(output_value)
	$IoGroup/Output1/ButtonCopy.show()
	$IoGroup/Output2/OutputValue.text = str(output_value_2)
	$IoGroup/Output2/ButtonCopy.show()
	$IoGroup/InputValue.editable = true
	$IoGroup/Calc.disabled = false
	$IoGroup/Calc.text = "Calculate!"
