extends Node
## Autoload "Game": estado global do jogo (ouro, nivel, progresso).
## Salva e carrega o progresso em user://save.json (pasta do usuario,
## funciona offline, sem servidor).
## Para usar em qualquer script: Game.add_gold(10), Game.gold, etc.

const SAVE_PATH := "user://save.json"

var gold: int = 0
var level: int = 1
var experience: int = 0
var current_region: int = 1
var current_map: String = "vila_do_refugio"

signal gold_changed(new_gold: int)
signal level_changed(new_level: int)


func _ready() -> void:
	load_game()


func add_gold(amount: int) -> void:
	gold += amount
	gold_changed.emit(gold)


func add_experience(amount: int) -> void:
	experience += amount
	var needed := level * 100
	while experience >= needed:
		experience -= needed
		level += 1
		needed = level * 100
		level_changed.emit(level)


func save_game() -> void:
	var data := {
		"gold": gold,
		"level": level,
		"experience": experience,
		"current_region": current_region,
		"current_map": current_map,
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Nao foi possivel salvar em " + SAVE_PATH)
		return
	file.store_string(JSON.stringify(data))
	file.close()


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var parsed = JSON.parse_string(file.get_as_text())
	file.close()
	if typeof(parsed) != TYPE_DICTIONARY:
		return
	gold = int(parsed.get("gold", 0))
	level = int(parsed.get("level", 1))
	experience = int(parsed.get("experience", 0))
	current_region = int(parsed.get("current_region", 1))
	current_map = String(parsed.get("current_map", "vila_do_refugio"))


func go_to_next_map() -> void:
	# Placeholder: a proxima cena (floresta_apodrecida.tscn) ainda nao existe.
	# Quando for criada, trocar para:
	#   get_tree().change_scene_to_file("res://scenes/floresta_apodrecida.tscn")
	print("Proximo mapa ainda nao criado: floresta_apodrecida.tscn")
	save_game()
