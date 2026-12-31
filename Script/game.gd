extends Node2D

var modelli_path = "res://NeuralNetwork/FileJson/modelli.json"
var modelli_dict: Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if EventBus.Lvl_Ai == "":
		return
	var modelli_json := FileAccess.get_file_as_string("res://NeuralNetwork/FileJson/modelli.json")
	modelli_dict = JSON.parse_string(modelli_json)
	_spawn_ai(EventBus.Lvl_Ai)

func _physics_process(_delta: float) -> void:
	if EventBus.Lvl_Ai == "":
		return

	var ai = get_tree().get_nodes_in_group("bird")[0]

	if not len(get_tree().get_nodes_in_group("schermo_end")) > 0:
		if EventBus.is_Dead:
			var lose_screen_scene = preload("res://Scene/lose_screen.tscn").instantiate()
			$Player.freeze = true
			ai.freeze = true
			_mostra_fine(lose_screen_scene)

		elif not ai.is_alive:
			var win_screen_scene = preload("res://Scene/win_screen.tscn").instantiate()
			ai.freeze = true
			$Player.freeze = true
			EventBus.Play = false
			_mostra_fine(win_screen_scene)

func _mostra_fine(scena: Control):
	$UI.add_child(scena)
	$UI.move_child(scena, 0)

func _spawn_ai(lvl_ai: String) -> void:
	var bird_ai = preload("res://Scene/AI.tscn").instantiate()
	bird_ai.rete = NeuraNetwork.new()
	bird_ai.rete.carica(modelli_dict[lvl_ai])
	bird_ai.position = Vector2(345, 540)
	add_child(bird_ai)
