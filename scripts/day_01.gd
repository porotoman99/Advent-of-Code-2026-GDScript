extends Node2D

const TIME_SCALE = 10.0
const CRATE_STACK_POSITIONS = [
	Vector2(  0,512),
	Vector2( 96,512),
	Vector2(192,512),
	Vector2(288,512),
	Vector2(384,512),
	Vector2(480,512),
	Vector2(576,512),
]
const CRATE_OFFSET = 64

@onready var crate_stacks : Array[Node2D]


func _ready():
	crate_stacks = []


func move_crate_stack(id: int, pos: int):
	var tween = create_tween()
	tween.tween_property(
			crate_stacks[id],
			"position",
			CRATE_STACK_POSITIONS[pos],
			0.05 / TIME_SCALE
		)


func append_crate_stack():
	var new_stack = Node2D.new()
	new_stack.position = CRATE_STACK_POSITIONS[min(len(crate_stacks),6)]
	crate_stacks.append(new_stack)
	$Visualization/CrateStacks.add_child(new_stack)


func add_crate_stack(value: int):
	if(len(crate_stacks) == 7):
		$Visualization/Gap.show()
	if($Visualization/Gap.visible):
		move_crate_stack(-3,3)
		move_crate_stack(-2,4)
		move_crate_stack(-1,5)
	append_crate_stack()
	add_crate(-1, value)


func add_crate(index: int, value: int):
	var new_crate = load("res://scenes/part_box.tscn").instantiate()
	new_crate.id = str(value)
	var crate_stack = crate_stacks[index]
	new_crate.position = Vector2(0, -CRATE_OFFSET * (len(crate_stack.get_children()) + 1))
	crate_stack.add_child(new_crate)


func sort_crates(values):
	for i in range(len(crate_stacks)):
		move_crate_stack(i,3)
	var indices : Array[int]
	indices = []
	for value in values:
		for i in range(len(crate_stacks)):
			var crate_stack = crate_stacks[i]
			if(crate_stack.get_child(0).id == str(value)):
				indices.append(i)
				break
	await get_tree().create_timer(0.1 / TIME_SCALE).timeout
	move_crate_stack(indices[0],0)
	move_crate_stack(indices[1],1)
	move_crate_stack(indices[2],2)
	move_crate_stack(indices[3],4)
	move_crate_stack(indices[4],5)
	move_crate_stack(indices[5],6)


func _on_calc_pressed():
	if(len($InputValue.text) == 0):
		return
	crate_stacks = []
	$Visualization/Gap.hide()
	for child in $Visualization/CrateStacks.get_children():
		child.queue_free()
	$Output1/OutputValue.text = ""
	$Output2/OutputValue.text = ""
	$Output1/ButtonCopy.hide()
	$Output2/ButtonCopy.hide()
	$Output1/LabelCopy.hide()
	$Output2/LabelCopy.hide()
	$InputValue.editable = false
	$Calc.disabled = true
	$Calc.text = "Calculating..."
	var input_value : String
	var values : Array[int]
	var counts : Array[int]
	input_value = $InputValue.text
	var lines := input_value.split("\n")
	
	for i in range(len(lines)):
		if(i):
			$InputValue.set_line_background_color(i-1,Color(0.125, 0.125, 0.125, 1.0))
		$InputValue.set_line_background_color(i,Color(0.165, 0.165, 0.165, 1.0))
		$InputValue.scroll_vertical = i
		var line = lines[i]
		if(line == ""):
			continue
		var value := int(line)
		if(value in values):
			var index := values.find(value)
			counts[index] += 1
			add_crate(index, value)
		else:
			values.append(value)
			counts.append(1)
			add_crate_stack(value)
		await get_tree().create_timer(0.1 / TIME_SCALE).timeout
	$InputValue.set_line_background_color(len(lines)-1,Color(0.125, 0.125, 0.125, 1.0))
	
	var zipped_list : Array[Array]
	for i in range(len(values)):
		zipped_list.append([counts[i],values[i]])
	zipped_list.sort()
	zipped_list.reverse()
	print(zipped_list)
	
	var output_value := 1
	var output_value_2 := 1
	output_value *= zipped_list[0][1]
	output_value *= zipped_list[1][1]
	output_value *= zipped_list[2][1]
	output_value_2 *= zipped_list[-1][1]
	output_value_2 *= zipped_list[-2][1]
	output_value_2 *= zipped_list[-3][1]
	var final_values = [
		zipped_list[0][1],
		zipped_list[1][1],
		zipped_list[2][1],
		zipped_list[-3][1],
		zipped_list[-2][1],
		zipped_list[-1][1],
	]
	sort_crates(final_values)
	
	$Output1/OutputValue.text = str(output_value)
	$Output1/ButtonCopy.show()
	$Output2/OutputValue.text = str(output_value_2)
	$Output2/ButtonCopy.show()
	$InputValue.editable = true
	$Calc.disabled = false
	$Calc.text = "Calculate!"


func _on_button_copy_pressed():
	DisplayServer.clipboard_set($Output1/OutputValue.text)
	$Output2/LabelCopy.hide()
	$Output1/LabelCopy.show()


func _on_button_copy_2_pressed():
	DisplayServer.clipboard_set($Output2/OutputValue.text)
	$Output1/LabelCopy.hide()
	$Output2/LabelCopy.show()
