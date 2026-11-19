extends CanvasLayer

var layer_positions : PoolVector2Array

func _exit_tree():
	layer_positions.resize(0) #clear the array
	for b in self.get_children():
		#add parallax layer position to the array
		layer_positions.append( b.position ) 

func _enter_tree():
	for idx in layer_positions.size():
		self.get_child(idx).motion_offset = -1 * layer_positions[idx]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
