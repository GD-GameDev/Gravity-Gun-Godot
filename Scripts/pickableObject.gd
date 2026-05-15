extends RigidBody3D

var Grabbed = false

func  _physics_process(delta: float) -> void:
	
	if Grabbed:
		pull(get_parent_node_3d().get_node("Player"),delta)
	
	

func push(player):
	
	apply_central_impulse(-player.get_node("Body/Head").global_transform.basis.z*player.Force)
	
func pull(player,delta):
	if self.name in player.ObjectInHand:
		
		var distance = global_position.distance_to(player.get_node("Body/Head/GunPoint").global_position)
		var direction = -(global_transform.origin-player.get_node("Body/Head/GunPoint").global_transform.origin).normalized()
		linear_velocity = direction*player.Force*distance
			#print(linear_velocity)
		
func drop():
	freeze = false
