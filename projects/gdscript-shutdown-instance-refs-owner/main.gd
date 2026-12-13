extends Node

class ImmortalSelf extends RefCounted:
	var a = self

class ImmortalSelfLambda extends RefCounted:
	var a = func(): print(self )

var immortal1 = ImmortalSelf.new()
var immortal2 = ImmortalSelfLambda.new()
