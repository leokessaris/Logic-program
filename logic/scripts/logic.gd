extends Node2D

var gridpoints = []
var inputPoints = []
var outputPoints = []
@export var inputs = 1
@export var outputs = 1
var input_resource = preload("res://scenes/input.tscn")
var output_resource = preload("res://scenes/output.tscn")

var linkArray = []


func _ready():
	call_deferred("collect_nodes")
	

func collect_nodes():
	var nodes = get_tree().get_nodes_in_group("auto_register")
	gridpoints = nodes
	print("Collected ", gridpoints.size(), " nodes")
	
	for grid_point in gridpoints:
		if grid_point.inputter:
			inputPoints.append(grid_point)
		elif grid_point.outputter:
			outputPoints.append(grid_point)
	
	for i in range(inputs):
		if i < inputPoints.size():
			var scene_instance = input_resource.instantiate()
			scene_instance.global_position = inputPoints[i].global_position
			add_child(scene_instance)
	
	for i in range(outputs):
		if i < outputPoints.size():
			var scene_instance = output_resource.instantiate()
			scene_instance.global_position = outputPoints[i].global_position
			add_child(scene_instance)
			

func _physics_process(delta: float) -> void:
	print(linkArray)
