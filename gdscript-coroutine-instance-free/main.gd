extends Node

signal b

class A extends Object:
	func coroutine(obj):
		print("Coroutine started")
		await obj.b
		print("Coroutine resumed")

func _ready() -> void:
	var orb = A.new()
	orb.coroutine(self )
	b.emit()
	orb.coroutine(self )
	orb.free()
	b.emit()
