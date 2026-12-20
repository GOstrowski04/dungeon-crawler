extends Node
class_name DamageTypes

enum Type {SLASH, IMPACT, FIRE, MAGIC}

static func get_trained_stat(type: Type) -> Stats.Type:
	if type == Type.SLASH or type == Type.IMPACT:
		return Stats.Type.PHYS_ATK
	elif type == Type.FIRE or type == Type.MAGIC:
		return Stats.Type.MAG_ATK
	else:
		push_error("Wrong assigned stat type!")
		return Stats.Type.PHYS_ATK
