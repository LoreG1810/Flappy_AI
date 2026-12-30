extends Control

func _process(_delta: float) -> void:
	$Decorazioni/ColorRect.color = EventBus.colore

func _on_gioca_pressed() -> void:
	# Fa partire il gioco
	get_tree().paused = false
	EventBus.Lvl_Ai = ""
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

func _on_pva_pressed() -> void:
	var lvl_ai_menu_scene = preload("res://Scene/lvl_ai_menu.tscn").instantiate()
	get_tree().paused = false
	$Menu.visible = false
	$Titolo.visible = false
	add_child(lvl_ai_menu_scene)

func _on_opzioni_pressed() -> void:
	var option_menu_scene = preload("res://Scene/option_menu.tscn").instantiate()
	get_tree().paused = false
	$Menu.visible = false
	$Titolo.visible = false
	add_child(option_menu_scene)

func _on_esci_pressed() -> void:
	# Quitta
	get_tree().quit()
