extends Button


func _on_pressed() -> void:
	Logic.linkArray.append(self)
