extends Node2D

@onready var color_rect: ColorRect = $ColorRect
@export var inputter = false
@export var outputter = false

func _ready():
	add_to_group("auto_register")

func _on_area_2d_mouse_entered():
	color_rect.color = Color(0.265, 0.265, 0.265)


func _on_area_2d_mouse_exited():
	color_rect.color = Color(0.492, 0.492, 0.492)
