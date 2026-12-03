extends Node2D

var target_pos
var ball_held=false;
#signal ball_touched(ball_held: bool)
var hoop_area: Area2D
@onready var hand_area: Area2D = $Hand_Area
var hoop_pos: Vector2
var hand_area_pos: Vector2
var ball_that_is_held = null
var hold_charge = 0

var throw_strength= 25
@export var flight_time:= 1.5
@export var player_name: String

func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not player_name:
		player_name = get_parent().player_name
	if not hoop_area:
		hoop_area = get_tree().get_first_node_in_group("left_hoop")
	else: 
		hoop_pos = hoop_area.global_position
	if ball_held:
		ball_that_is_held.global_position=$Hand_Area.global_position
	if ball_held and Input.is_action_just_released(player_name + "jump"):
		throw_ball(delta)
	var arm_idle= -($"..".rotation)
	var arm_straight=deg_to_rad(180)-($"..".rotation)
	if Input.is_action_pressed(player_name + "jump"):
		target_pos=arm_straight
		hold_charge = clamp((hold_charge+3.0), 0.0, 100.0)
	else:
		target_pos=arm_idle
		hold_charge = 0;
	rotation= move_toward(rotation, target_pos,10*delta)
	

func throw_ball(delta: float) -> void:
	#var direction: Vector2 = hand_area.global_position.direction_to(hoop_pos)
	#print(direction) 
	#ball_that_is_held.throw(direction * throw_strength * delta)
	var x_f = hoop_pos
	var g: Vector2 = ProjectSettings.get_setting("physics/2d/default_gravity_vector") * ProjectSettings.get_setting("physics/2d/default_gravity") * ball_that_is_held.gravity_scale
	var x_i: Vector2 = hand_area.global_position
	var randomness: Vector2 = Vector2(randf_range(-15,15),randf_range(-15,15))
	var v_i: Vector2 = (x_f - x_i)/flight_time - 0.5 * g * flight_time + randomness
	ball_that_is_held.throw(hold_charge/100.0 * v_i * 0.015 * delta)
	hold_charge = 0;
	ball_that_is_held=null
	ball_held = false

func _on_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.is_in_group("ball"):
		ball_that_is_held= area.get_parent()
		ball_that_is_held.call_deferred("hold")
		ball_held=true;
	

	
