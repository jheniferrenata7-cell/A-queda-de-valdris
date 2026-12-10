class_name Enemy
extends CharacterBody2D
## Inimigo basico (esqueleto ou slime) de A Queda de Valdris.
## Persegue o jogador dentro do alcance e ataca ao encostar.
## Ao morrer, solta ouro (somado pelo autoload Game).

signal died(enemy: Enemy)

@export var max_hp: int = 30
@export var speed: float = 60.0
@export var chase_range: float = 220.0
@export var attack_damage: int = 8
@export var attack_cooldown: float = 1.0
@export var attack_range: float = 32.0
@export var gold_drop: int = 5

var hp: int = 30
var _attack_timer: float = 0.0


func _ready() -> void:
	add_to_group("enemies")
	hp = max_hp


func _physics_process(delta: float) -> void:
	_attack_timer = maxf(0.0, _attack_timer - delta)
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var to_player := player.global_position - global_position
	var distance := to_player.length()
	if distance <= chase_range and distance > attack_range:
		velocity = to_player.normalized() * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()

	if distance <= attack_range and _attack_timer <= 0.0:
		_attack_timer = attack_cooldown
		if player.has_method("take_damage"):
			player.take_damage(attack_damage)


func take_damage(amount: int) -> void:
	hp = maxi(0, hp - amount)
	if hp <= 0:
		_die()


func _die() -> void:
	Game.add_gold(gold_drop)
	died.emit(self)
	queue_free()
