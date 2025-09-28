extends CharacterBody2D
@onready var animated_sprite = $AnimatedSprite2D
@export var speed = 1200
@export var gravity = 70
@export var jump_force = 3000

var respawn_point: Vector2
func respawn():
	velocity = Vector2.ZERO  # Stop any movement
	position = respawn_point  # Teleport to respawn
func _ready() -> void:
	# Set the initial respawn point to the player's starting position
	respawn_point = position

func _on_world_boundary_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()
		


func _on_debuffer_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn_point = position  # Update player's respawn point
		speed -= 200
		jump_force -= 1020

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity.y += gravity
		if velocity.y > 2000:
			velocity.y = 2000
	if Input.is_action_just_pressed("jump") && is_on_floor():
		velocity.y = -jump_force
	if Input.is_action_just_pressed("jump"): #&& is_on_wall():
		velocity.y = -jump_force
		await get_tree().create_timer(1.5).timeout
		
	var direction = Input.get_axis("move_left" , "move_right")
	velocity.x = speed * direction
	move_and_slide()
	handle_movement_animation(direction)
func handle_movement_animation(dir) :
	if is_on_floor():
		if !velocity:
			animated_sprite.play("Idle")
		if velocity :
			animated_sprite.play("Walk")
			toggle_flip_sprite(dir)
	elif !is_on_floor() && !is_on_wall():
		animated_sprite.play("Falling")
		
		
func toggle_flip_sprite(dir):
	if dir == -1:
		animated_sprite.flip_h = false
	if dir == 1:
		animated_sprite.flip_h = true 



	


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()


func _on_area_2d_3_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()

func _on_area_2d_4_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()


func _on_area_2d_5_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()   
   


func _on_area_2d_6_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://Daydream/TITLE.tscn")
