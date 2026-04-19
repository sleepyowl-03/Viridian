extends CharacterBody2D

@onready var health_bar: ProgressBar = $HealthBar  # Reference to the ProgressBar node
@export var damage: int = 20  # Damage amount
@export var max_health: int = 100  # Max health set in Inspector
@export var target_group: String = ""  # Define target group (e.g., "plants" for bugs, "bugs" for plants)
var health: int = max_health  # Current health

func _ready() -> void:
	# Initialize the health bar values
	health_bar.min_value = 0
	health_bar.max_value = max_health
	health_bar.value = health  

# Triggered when a body shape enters the Area2D
func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group(target_group):  # Attack only the target group
		if has_method("get_damage") and body.has_method("decrease_health"):
			body.decrease_health(get_damage())  # Apply damage to the target

func get_damage() -> int:
	return damage

# Function to reduce health
func decrease_health(amount: int) -> void:
	health -= amount  # Reduce health
	health = max(0, health)  # Ensure health doesn't go below zero
	health_bar.value = health  # Update ProgressBar value
	print(name, " health:", health, " / ", max_health)

	if health <= 0:
		print(name, " defeated!")  # Debug message
		queue_free()  # Remove the node when health reaches 0
