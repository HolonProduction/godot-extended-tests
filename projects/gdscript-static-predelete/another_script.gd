class StaticValue:
	var name: String

	func _init(name: String):
		self.name = name

	func _notification(what: int) -> void:
		match what:
			NOTIFICATION_PREDELETE:
				print("NOTIFICATION_PREDELETE: " + name)

static var variable := StaticValue.new("Preloaded Script")
