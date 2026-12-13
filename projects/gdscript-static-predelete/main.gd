extends Node

class StaticValue:
	var name: String

	func _init(name: String):
		self.name = name

	func _notification(what: int) -> void:
		match what:
			NOTIFICATION_PREDELETE:
				print("NOTIFICATION_PREDELETE: " + name)

static var variable := StaticValue.new("Main Scene Script")

class InnerClass:
	static var variable := StaticValue.new("Inner Class")

const AnotherScript = preload("res://another_script.gd")
const ACyclicScript = preload("res://a_cyclic_script.gd")
