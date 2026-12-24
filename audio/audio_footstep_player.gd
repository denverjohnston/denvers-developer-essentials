extends AudioStreamPlayer3D


@export var timer: Timer
@export var ray_cast_3d: RayCast3D

const STONE = preload("uid://dnk13byr4jyn1") # Red vertex
const GRASS = preload("uid://b8r7blalwpp7x") # Green vertex
const WATER = preload("uid://b4ht7lk0io6t7") # Blue vertex


func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)


func _on_timer_timeout() -> void:
	var input = Input.get_vector("move_right", "move_left", "move_forward", "move_backward")
	if not input:
		return
	ray_cast_3d.force_raycast_update()
	if ray_cast_3d.is_colliding():
		var collider = ray_cast_3d.get_collider().owner
		var collision_point = ray_cast_3d.get_collision_point()
		var vertex_color: Color = collider.get_color_at_world_pos(collision_point)
		if vertex_color.r > 0.5:
			stream = STONE
			play()
		elif vertex_color.g > 0.5:
			stream = GRASS
			play()
		elif vertex_color.b > 0.5:
			stream = WATER
			play()
		else:
			stop()
		await get_tree().create_timer(4.0).timeout
		stop()
