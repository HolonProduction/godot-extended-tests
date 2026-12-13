extends Node

func _init() -> void:
	var root := (Engine.get_main_loop() as SceneTree).root
	print("_init(): root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
	print("_init(): self.is_ancestor_of(root) == ", self.is_ancestor_of(root))

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_PARENTED:
			var root := (Engine.get_main_loop() as SceneTree).root
			print("NOTIFICATION_PARENTED: root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
			print("NOTIFICATION_PARENTED: self.is_ancestor_of(root) == ", self.is_ancestor_of(root))
		NOTIFICATION_UNPARENTED:
			var root := (Engine.get_main_loop() as SceneTree).root
			print("NOTIFICATION_UNPARENTED: root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
			print("NOTIFICATION_UNPARENTED: self.is_ancestor_of(root) == ", self.is_ancestor_of(root))
		NOTIFICATION_PREDELETE:
			var root := (Engine.get_main_loop() as SceneTree).root
			print("NOTIFICATION_PREDELETE: root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
			print("NOTIFICATION_PREDELETE: self.is_ancestor_of(root) == ", self.is_ancestor_of(root))

func _enter_tree() -> void:
	var root := (Engine.get_main_loop() as SceneTree).root
	print("_enter_tree(): root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
	print("_enter_tree(): self.is_ancestor_of(root) == ", self.is_ancestor_of(root))

func _exit_tree() -> void:
	var root := (Engine.get_main_loop() as SceneTree).root
	print("_exit_tree(): root.is_ancestor_of(self) == ", root.is_ancestor_of(self))
	print("_exit_tree(): self.is_ancestor_of(root) == ", self.is_ancestor_of(root))
