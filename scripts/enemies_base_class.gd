extends Node2D

var isIsolated :bool = false

func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if $NearbyEnemyDetectorArea.get_overlapping_areas().is_empty() == false:
		scanForNearEnemy()
	else:
		isIsolated = true
	
func scanForNearEnemy():
	var surroundingEnemies = $NearbyEnemyDetectorArea.get_overlapping_areas()
	var visibleSurrEnemies :Array = []
	
	for i in surroundingEnemies:
		if i != $DetectibleAreaForOtherEnemy:
			$NearestEnemyFinder.look_at(i.global_position)
			$NearestEnemyFinder.force_raycast_update()
			if $NearestEnemyFinder.is_colliding():
				if $NearestEnemyFinder.get_collider() != null:
					if $NearestEnemyFinder.get_collider().is_in_group("Enemies"):
						isIsolated = false
						visibleSurrEnemies.append(i)
						
			if visibleSurrEnemies.is_empty():
				isIsolated = true
