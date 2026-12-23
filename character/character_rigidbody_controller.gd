extends RigidBody3D


@export_group("Spring")
@export var spring_raycast: RayCast3D
@export var spring_strength := 10000.0
@export var spring_damping := 500.0
@export var spring_rest_dist := 0.5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	# If raycast is colliding, apply spring force.
	spring_raycast.force_raycast_update()
	if spring_raycast.is_colliding():
		var contact: Vector3 = spring_raycast.get_collision_point()
		var normal: Vector3 = spring_raycast.get_collision_normal()
		var world_vel: Vector3 = _get_point_velocity(contact)
		var local_vel: float = spring_raycast.global_basis.y.dot(world_vel)
		var damping_force: float = spring_damping * local_vel
		var spring_length: float = global_position.distance_to(contact)
		var spring_offset: float = spring_rest_dist - spring_length
		var spring_force: float = spring_strength * spring_offset
		var force_vec: Vector3 = (spring_force - damping_force) * normal
		var force_pos: Vector3 = contact - (global_transform * center_of_mass)
		apply_force(force_vec, force_pos)
	
	# Apply movement force based on input.
	var move_input: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if move_input:
		apply_central_force(Vector3(move_input.x, 0, move_input.y) * 2000)


# Helper to get local velocity at a point.
func _get_point_velocity(point: Vector3) -> Vector3:
	return linear_velocity + angular_velocity.cross(point - global_position)
