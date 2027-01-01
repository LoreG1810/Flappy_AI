extends Node2D

var modelli_path = "res://NeuralNetwork/FileJson/modelli.json"
var modelli_dict: Dictionary = {}
var ai: CharacterBody2D = null
var is_ai := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if EventBus.Lvl_Ai == "":
		return
	is_ai = true
	var modelli_json := FileAccess.get_file_as_string("res://NeuralNetwork/FileJson/modelli.json")
	modelli_dict = JSON.parse_string(modelli_json)
	_spawn_ai(EventBus.Lvl_Ai)

func _physics_process(_delta: float) -> void:
	if get_tree().get_node_count_in_group("schermo_end") != 0:
		return

	if EventBus.is_Dead:
		var lose_screen_scene = preload("res://Scene/lose_screen.tscn").instantiate()
		$Player.freeze = true
		if is_ai:
			ai.freeze = true
		_mostra_fine(lose_screen_scene)

	elif is_ai and not ai.is_alive:
		var win_screen_scene = preload("res://Scene/win_screen.tscn").instantiate()
		ai.freeze = true
		$Player.freeze = true
		EventBus.Play = false
		_mostra_fine(win_screen_scene)

func _mostra_fine(scena: Control):
	$UI/ScoreLable.add_theme_color_override("font_color", "#ffffff")
	$UI.add_child(scena)
	$UI.move_child(scena, 0)

func _spawn_ai(lvl_ai: String) -> void:
	var bird_ai = preload("res://Scene/AI.tscn").instantiate()
	bird_ai.rete = NeuraNetwork.new()
	bird_ai.rete.carica(modelli_dict[lvl_ai])
	bird_ai.position = Vector2(345, 540)
	ai = bird_ai
	add_child(bird_ai)
