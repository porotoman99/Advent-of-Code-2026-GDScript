extends Node2D

@export var id : String


func _ready():
	$Graphics/ID.text = id
