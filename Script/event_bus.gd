# Questo file gestisce la logica del gioco che "salta" tra scene
extends Node

# Quando si fa un punto
signal Score
# Variabile che contiene il punteggio
var current_score: int = 0
# Quando il player muore
signal Death
# qunado un AI muore
signal AI_Death(bird)
# Se il personaggio è morto
var is_Dead: bool = false
# Se può saltare
var Play: bool = true
# Da il colore del personaggio
var colore: Color = "#5fcde4"
# Dice al game che livello di ai spawnare
var Lvl_Ai := ""
var blocco_salta := 0.0

func _ready() -> void:
	# Funziona sempre
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Connette i segnali
	Score.connect(_on_score)
	Death.connect(_on_death)

func _process(delta: float) -> void:
	if blocco_salta > 0:
		blocco_salta -= delta
		return

	if not Play and Input.is_action_just_pressed("Salta"):
		_restart_game()
		get_tree().call_deferred("change_scene_to_file", "res://Scene/main_menu.tscn")

# Agiorna la score
func _on_score():
	current_score += 1

# Resetta la score 
func _on_death():
	Play = false
	is_Dead = true

# Resetta il gioco
func _restart_game() -> void:
	current_score = 0
	Play = true
	is_Dead = false
	get_tree().paused = false
