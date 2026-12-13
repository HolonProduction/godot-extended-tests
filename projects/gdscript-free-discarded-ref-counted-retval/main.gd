extends Node

class Count:
	func _notification(what):
		if what == NOTIFICATION_PREDELETE:
			print("NOTIFICATION_PREDELETE")

func ref() -> RefCounted:
	return Count.new()

signal b

func coroutine():
	ref()
	await b

func _ready() -> void:
	ref()
	print("next")
	coroutine()
	print("end")
