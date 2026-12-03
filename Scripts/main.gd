extends Node2D

const BALL = preload("res://Scenes/ball.tscn")
const PLAYER = preload("res://Scenes/player.tscn") 
const HOOP = preload("res://Scenes/hoop.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.time_scale=1.25
	var ball = BALL.instantiate()
	$".".add_child(ball)
	var left_hoop = HOOP.instantiate()
	$".".add_child(left_hoop)
	deal_with_players("p3_", Vector2(1050,800))
	deal_with_players("p4_", Vector2(1100,800))

func deal_with_players(name: String, pos: Vector2) -> void:
	var player = PLAYER.instantiate()
	player.position = pos
	var torso = player.get_node("Torso")
	torso.player_name = name
	add_child(player)
