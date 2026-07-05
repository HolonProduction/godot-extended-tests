extends Node

class StaticValue:
	var name: String

	func _init(name: String):
		self.name = name

	func _notification(what: int) -> void:
		match what:
			NOTIFICATION_PREDELETE:
				print(name + ": NOTIFICATION_PREDELETE received")

static var variable := StaticValue.new("Main Scene Script")
