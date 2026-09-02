class_name Player_Camera extends Camera2D



# Called when the node enters the scene tree for the first time.
func _ready():
	LevelManager.tile_map_bounds_changed.connect(UpdateLimits)
	UpdateLimits(LevelManager.current_tilemap_bounds)
	pass # Replace with function body.


func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return
	limit_left = int(bounds[0].x)
	limit_right = int(bounds[1].x)
	limit_bottom = int(bounds[1].y)
	limit_top = int(bounds[0].y)
	pass
	
