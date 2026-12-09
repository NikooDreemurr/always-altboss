extends Mod # stickbug's code

func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(Callbacks.MODIFY_ENEMY_POOL.LATE, _force_alt_boss)

func _force_alt_boss(prevent_modifying: bool, pool: Dictionary[String, float], act: int, level: int) -> bool:
	if prevent_modifying:
		return prevent_modifying
	
	if act == 0 and level == 3:
		pool.clear()
		pool[Enemies.OMELAS] = 1.0
		return true

	if act == 1 and level == 3:
		pool.clear()
		pool[Enemies.BIG_SISTER] = 1.0
		return true

	if act == 2 and level == 3:
		pool.clear()
		pool[Enemies.CHIMERA] = 1.0
		return true

	return prevent_modifying
