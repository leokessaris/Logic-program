extends Button

var scene_resource = preload("res://scenes/not.tscn")

func _on_pressed() -> void:
	var scene_instance = scene_resource.instantiate()
	scene_instance.global_position = global_position
	get_tree().current_scene.add_child(scene_instance)
