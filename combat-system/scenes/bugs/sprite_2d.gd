extends Sprite2D

@onready var collision_shape: CollisionShape2D = $"../CollisionShape2D"  # Get CollisionShape2D

func _ready() -> void:
	modulate.a8 = 30  # Make the sprite semi-transparent
	update_range_visual()

func update_range_visual() -> void:
	if collision_shape.shape is CircleShape2D:
		var radius = collision_shape.shape.radius * collision_shape.scale.x  # Multiply by scale
		scale = Vector2(radius * 2 / texture.get_width(), radius * 2 / texture.get_height())  # Scale sprite properly
