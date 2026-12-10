class_name Player
extends CharacterBody2D
## Jogador principal (Cavaleiro) de A Queda de Valdris.
## Movimento WASD/setas, ataque corpo a corpo com Espaco ou Z.

signal hp_changed(current_hp: int, max_hp: int)
signal mp_changed(current_mp: int, max_mp: int)
signal died

const SPEED := 120.0
const ATTACK_COOLDOWN := 0.5
const ATTACK_RANGE := 56.0
const ATTACK_DAMAGE := 15

@export var max_hp: int = 100
@export var max_mp: int = 50
@export var attack_damage: int = ATTACK_DAMAGE

var hp: int = 100
var mp: int = 50
var _attack_timer: float = 0.0
var _facing: Vector2 = Vector2.DOWN


func _ready() -> void:
	add_to_group("player")
	hp = max_hp
	mp = max_mp


func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * SPEED
	if input_dir != Vector2.ZERO:
		_facing = input_dir.normalized()
	move_and_slide()

	_attack_timer = maxf(0.0, _attack_timer - delta)
	if Input.is_action_just_pressed("attack"):
		attack()


func attack() -> void:
	if _attack_timer > 0.0:
		return
	_attack_timer = ATTACK_COOLDOWN
	# Golpe corpo a corpo: atinge inimigos do grupo "enemies" dentro do alcance.
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(enemy):
			continue
		if global_position.distance_to(enemy.global_position) <= ATTACK_RANGE:
			if enemy.has_method("take_damage"):
				enemy.take_damage(attack_damage)


func take_damage(amount: int) -> void:
	hp = maxi(0, hp - amount)
	hp_changed.emit(hp, max_hp)
	if hp <= 0:
		died.emit()


func heal(amount: int) -> void:
	hp = mini(max_hp, hp + amount)
	hp_changed.emit(hp, max_hp)


func spend_mp(amount: int) -> bool:
	if mp < amount:
		return false
	mp -= amount
	mp_changed.emit(mp, max_mp)
	return true


func restore_mp(amount: int) -> void:
	mp = mini(max_mp, mp + amount)
	mp_changed.emit(mp, max_mp)
