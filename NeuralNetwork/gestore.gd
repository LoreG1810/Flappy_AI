extends Node
# Gestisce l'allenamento: aspetta una generazione da Python, la fa giocare
# e scrive i risultati. Va messo come figlio del nodo che ha spawner_muri.gd.

const SCENA_AI = preload("res://Scene/AI.tscn")
const FILE_GENERAZIONE = "res://NeuralNetwork/FileJson/generazione.json"
const FILE_RISULTATI = "res://NeuralNetwork/FileJson/risultati.json"

# Quante volte più veloce del normale va il gioco
@export var velocita_gioco: float = 4.0
# Dopo quanti secondi di gioco la generazione viene fermata
@export var tempo_massimo: float = 120.0

# Numero dell'ultima generazione giocata (-1 = nessuna)
var generazione: int = -1
# Se gli uccelli stanno giocando
var in_gioco: bool = false
# Se ci sono risultati ancora da scrivere
var da_salvare: bool = false
# Uccelli ancora in volo
var vivi: Array = []
# Una riga per ogni uccello morto
var risultati: Array = []
# Secondi di gioco passati in questa generazione
var tempo_gen: float = 0.0
# Secondi passati dall'ultimo controllo dei file
var attesa: float = 0.0

# Il nodo sopra il gestore, quello che crea i muri
@onready var spawner = $"../SpawnerMuri"

func _ready() -> void:
	# Muri fermi finché non arriva una generazione
	EventBus.Play = false
	EventBus.AI_Death.connect(_quando_muore)
	# Accelera il gioco: più passi fisici al secondo, ma tutti lunghi uguali
	Engine.time_scale = velocita_gioco
	Engine.physics_ticks_per_second = int(60 * velocita_gioco)
	Engine.max_physics_steps_per_frame = int(8 * velocita_gioco)

func _exit_tree() -> void:
	# Rimette tutto com'era per il gioco normale
	EventBus.Play = true
	EventBus.current_score = 0
	Engine.time_scale = 1.0
	Engine.physics_ticks_per_second = 60
	Engine.max_physics_steps_per_frame = 8

# Tra una partita e l'altra: salva i risultati o cerca una nuova generazione
func _process(delta: float) -> void:
	if in_gioco:
		return
	attesa += delta
	if attesa < 1.0:
		return
	attesa = 0.0
	if da_salvare:
		# Se il salvataggio non riesce, riprova al prossimo giro
		da_salvare = not salva_risultati()
	else:
		cerca_generazione()

# Durante la partita
func _physics_process(delta: float) -> void:
	if not in_gioco:
		return
	tempo_gen += delta
	# Il punteggio del migliore decide se i muri si muovono
	for uccello in vivi:
		EventBus.current_score = max(EventBus.current_score, uccello.score)
	# Ferma gli uccelli troppo bravi, che non morirebbero mai
	if tempo_gen >= tempo_massimo:
		for uccello in vivi.duplicate():
			uccello.muori()

func cerca_generazione() -> void:
	var dati = leggi_json(FILE_GENERAZIONE)
	# Se il numero è lo stesso di prima, Python non ha ancora finito
	if dati == null or int(dati["generazione"]) == generazione:
		return
	generazione = int(dati["generazione"])
	inizia_generazione(dati["popolazione"])

func inizia_generazione(popolazione: Array) -> void:
	risultati.clear()
	vivi.clear()
	tempo_gen = 0.0
	EventBus.current_score = 0
	spawner.ricominca()

	# Crea un uccello per ogni individuo, ognuno con la sua rete
	for individuo in popolazione:
		var uccello = SCENA_AI.instantiate()
		uccello.stay_dead = false
		uccello.id = int(individuo["id"])
		uccello.rete = NeuraNetwork.new()
		uccello.rete.carica(individuo)
		uccello.position = Vector2(500, 540)
		spawner.add_child(uccello)
		vivi.append(uccello)

	EventBus.Play = true
	in_gioco = true

# Chiamata dal segnale AI_Death
func _quando_muore(uccello) -> void:
	risultati.append({
		"id": uccello.id,
		"tempo": uccello.tempo,
		"score": uccello.score
	})
	vivi.erase(uccello)
	# Morti tutti: ferma i muri e prepara il salvataggio
	if vivi.is_empty():
		print("Generazione ", generazione, " finita, miglior punteggio: ", EventBus.current_score)
		in_gioco = false
		EventBus.Play = false
		da_salvare = true

# Restituisce null se il file manca o non è ancora valido
func leggi_json(percorso: String):
	if not FileAccess.file_exists(percorso):
		return null
	var json := JSON.new()
	if json.parse(FileAccess.get_file_as_string(percorso)) != OK:
		return null
	return json.data

# Scrive prima su un file .tmp, così Python non legge mai un file a metà
func salva_risultati() -> bool:
	var finale := ProjectSettings.globalize_path(FILE_RISULTATI)
	var temporaneo := finale + ".tmp"
	var file := FileAccess.open(temporaneo, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify({"generazione": generazione, "risultati": risultati}, "\t"))
	file.close()
	return DirAccess.rename_absolute(temporaneo, finale) == OK
