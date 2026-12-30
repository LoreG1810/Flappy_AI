extends Control

# Azione che sta aspettando un nuovo tasto. Vuota = nessuna
var azione_in_attesa: String = ""

@onready var tasto_salta: Button = $Menu/Salta/Button
@onready var tasto_pausa: Button = $Menu/PausaIndietro/Button
@onready var color_picker: ColorPickerButton = $Menu/Colore/ColorPickerButton

func _ready() -> void:
	color_picker.color = EventBus.colore
	aggiorna_testi()
	
# Scrive sui pulsanti il tasto assegnato in questo momento
func aggiorna_testi() -> void:
	tasto_salta.text = nome_tasto("Salta")
	tasto_pausa.text = nome_tasto("Pausa")

func nome_tasto(azione: String) -> String:
	return InputMap.action_get_events(azione)[0].as_text().trim_suffix(" - Physical")

func _on_color_changed(color: Color):
	EventBus.colore = color

func _on_tasto_salta_pressed() -> void:
	azione_in_attesa = "Salta"
	tasto_salta.text = "Scegli un tasto..."

func _on_tasto_pausa_pressed() -> void:
	azione_in_attesa = "Pausa"
	tasto_pausa.text = "Scegli un tasto..."

# Riceve il nuovo tasto
func _input(event: InputEvent) -> void:
	# Se nessuno sta cambiando un tasto non facciamo niente
	if azione_in_attesa == "":
		return
	# Accettiamo solo tastiera e mouse, e solo quando vengono premuti
	if not (event is InputEventKey or event is InputEventMouseButton):
		return
	if not event.is_pressed():
		return

	# Il tasto serve solo a noi: non deve cliccare pulsanti o chiudere la schermata
	get_viewport().set_input_as_handled()

	# Se il tasto è già usato dall'altra azione lo ignoriamo
	var altra: String = "Pausa" if azione_in_attesa == "Salta" else "Salta"
	if not event.is_action(altra):
		InputMap.action_erase_events(azione_in_attesa)
		InputMap.action_add_event(azione_in_attesa, event)

	azione_in_attesa = ""
	aggiorna_testi()

# Esc fa la stessa cosa del pulsante Indietro
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Pausa"):
		get_viewport().set_input_as_handled()
		_on_torna_al_menu_pressed()

func _on_torna_al_menu_pressed() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://Scene/main_menu.tscn")
