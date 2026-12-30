extends Control

var modelli_path = "res://NeuralNetwork/FileJson/modelli.json"
var modelli_dict: Dictionary = {}

func _ready() -> void:
	var modelli_json := FileAccess.get_file_as_string("res://NeuralNetwork/FileJson/modelli.json")
	modelli_dict = JSON.parse_string(modelli_json)

func _on_facile_pressed() -> void:
	EventBus.Lvl_Ai = "Facile"
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

func _on_media_pressed() -> void:
	EventBus.Lvl_Ai = "Medio"
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

func _on_difficile_pressed() -> void:
	EventBus.Lvl_Ai = "Difficile"
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

func _on_impossibile_pressed() -> void:
	EventBus.Lvl_Ai = "Impossibile"
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

# Esc fa la stessa cosa del pulsante Indietro
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Pausa"):
		get_viewport().set_input_as_handled()
		_on_torna_al_menu_pressed()

func _on_torna_al_menu_pressed() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://Scene/main_menu.tscn")
