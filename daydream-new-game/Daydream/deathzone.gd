extends Area2D
signal respawned()
var checkpoint_manager
var player
var last_location
func _ready() -> void:
	checkpoint_manager = get_parent().get_node("CheckpointManager")
	player = get_parent().get_node("Player")
	
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") :
		respawned.emit()
		
		#killPlayer()

		
func killPlayer():
	player.position = checkpoint_manager.last_location
