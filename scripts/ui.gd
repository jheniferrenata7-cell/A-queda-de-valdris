extends CanvasLayer
## HUD de A Queda de Valdris: barras de HP/MP, ouro, nivel e botoes de habilidade.
## Os nos referenciados com % precisam ter "Unique Name" ativado na cena
## (HPBar, MPBar, GoldLabel, LevelLabel, BtnAttack, BtnDefend, BtnMagic, BtnPotion).

@onready var hp_bar: ProgressBar = %HPBar
@onready var mp_bar: ProgressBar = %MPBar
@onready var gold_label: Label = %GoldLabel
@onready var level_label: Label = %LevelLabel


func _ready() -> void:
	var player := get_tree().get_first_node_in_group("player")
	if player != null:
		if player.has_signal("hp_changed"):
			player.hp_changed.connect(_on_player_hp_changed)
		if player.has_signal("mp_changed"):
			player.mp_changed.connect(_on_player_mp_changed)
		hp_bar.max_value = player.max_hp
		hp_bar.value = player.hp
		mp_bar.max_value = player.max_mp
		mp_bar.value = player.mp

	gold_label.text = "Ouro: %d" % Game.gold
	level_label.text = "Nv %d" % Game.level
	Game.gold_changed.connect(_on_gold_changed)
	Game.level_changed.connect(_on_level_changed)

	%BtnAttack.pressed.connect(_on_attack_pressed)
	%BtnDefend.pressed.connect(_on_defend_pressed)
	%BtnMagic.pressed.connect(_on_magic_pressed)
	%BtnPotion.pressed.connect(_on_potion_pressed)


func _on_player_hp_changed(current_hp: int, max_hp: int) -> void:
	hp_bar.max_value = max_hp
	hp_bar.value = current_hp


func _on_player_mp_changed(current_mp: int, max_mp: int) -> void:
	mp_bar.max_value = max_mp
	mp_bar.value = current_mp


func _on_gold_changed(new_gold: int) -> void:
	gold_label.text = "Ouro: %d" % new_gold


func _on_level_changed(new_level: int) -> void:
	level_label.text = "Nv %d" % new_level


func _get_player() -> Node:
	return get_tree().get_first_node_in_group("player")


func _on_attack_pressed() -> void:
	var player := _get_player()
	if player != null and player.has_method("attack"):
		player.attack()


func _on_defend_pressed() -> void:
	# Habilidade de defesa ainda nao implementada (placeholder).
	print("Defesa: ainda nao implementada.")


func _on_magic_pressed() -> void:
	var player := _get_player()
	if player != null and player.has_method("spend_mp"):
		if player.spend_mp(10):
			print("Magia lancada! (-10 MP)")
		else:
			print("MP insuficiente.")


func _on_potion_pressed() -> void:
	var player := _get_player()
	if player != null and player.has_method("heal"):
		player.heal(30)
		print("Pocao usada: +30 HP.")


func _on_exit_trigger_body_entered(body: Node2D) -> void:
	# Ligado ao sinal body_entered da Area2D "ExitTrigger" da Vila do Refugio.
	if body.is_in_group("player"):
		Game.go_to_next_map()
