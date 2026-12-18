extends Node

const INPUT_WINDOW := 0.12
const CONTACT_WINDOW := 0.10
const REBOUND_LOCK := 0.16
const AIR_ACCEL := 5.0
const TAP_WINDOW := 0.4
const TAP_ANGLE := PI / 3.0

# Only the owning player's on-foot simulation calls this node.
var _owner_id := 0
var _last_frame := -1
var _jump_left := 0.0
var _wall_left := 0.0
var _lock_left := 0.0
var _normal := Vector3.ZERO
var _used := false
var _tap_left := 0.0


func _mod_init(_hood, mod: Dictionary) -> void:
	add_to_group(mod.id)


func controls_air(body: CharacterBody3D, grounded: bool, allowed: bool, delta: float) -> bool:
	var frame := Engine.get_physics_frames()
	var changed := _owner_id != body.get_instance_id()
	if grounded or changed:
		_used = false
	if grounded or changed or not allowed or frame != _last_frame + 1:
		_jump_left = 0.0
		_wall_left = 0.0
		_lock_left = 0.0
		_tap_left = TAP_WINDOW if grounded and allowed and body.velocity.y > 0.0 else 0.0
	_owner_id = body.get_instance_id()
	_last_frame = frame
	if grounded or not allowed:
		return false
	_lock_left -= delta
	if not _used:
		_jump_left -= delta
		_wall_left -= delta
		if Input.is_action_just_pressed(&"jump"):
			_jump_left = INPUT_WINDOW
		if body.is_on_wall():
			for index in body.get_slide_collision_count():
				var hit := body.get_slide_collision(index)
				var normal := hit.get_normal()
				if absf(normal.y) < 0.2 and hit.get_collider() is StaticBody3D:
					_normal = Vector3(normal.x, 0.0, normal.z).normalized()
					_wall_left = CONTACT_WINDOW
					break
	return true


func steer(body: CharacterBody3D, planar: Vector3, wish: Vector3, speed: float,
		jump: float, delta: float) -> Vector3:
	if not _used and _jump_left > 0.0 and _wall_left > 0.0:
		_used = true
		_lock_left = REBOUND_LOCK
		_tap_left = TAP_WINDOW
		body.velocity.y = jump
		var kick := speed * 1.25
		return (planar.slide(_normal) + _normal * kick).limit_length(speed * 1.55)

	# Give the player time to release forward after hitting the wall.
	if _lock_left > 0.0 and wish.dot(_normal) < 0.0:
		wish = wish.slide(_normal)
	# A fresh direction redirects momentum during the launch window.
	if _tap_left > 0.0:
		_tap_left -= delta
		if not wish.is_zero_approx() and not planar.is_zero_approx() and (
				Input.is_action_just_pressed(&"move_forward") or Input.is_action_just_pressed(&"move_back")
				or Input.is_action_just_pressed(&"move_left") or Input.is_action_just_pressed(&"move_right")):
			var turn := planar.signed_angle_to(wish, Vector3.UP)
			planar = planar.rotated(Vector3.UP, clampf(turn, -TAP_ANGLE, TAP_ANGLE))
	# Accelerate along the requested heading without braking sideways momentum.
	# Preserve an existing boost but don't build unlimited speed by circling.
	var room := maxf(0.0, speed - planar.dot(wish))
	var impulse := minf(room, AIR_ACCEL * speed * delta)
	return (planar + wish * impulse).limit_length(maxf(planar.length(), speed))
