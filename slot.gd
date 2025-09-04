extends Control

@export var item = ItemDB.EMPTY
@onready var texture_rect: TextureRect = $TextureRect

var _is_preview = false
var draging = false
var droping = false
var droped = false

func get_inv():
	var parent = get_parent().get_parent().get_parent()
	if not (parent is Inv):
		parent = get_parent().get_parent()
	assert(parent is Inv)
	return parent

func _ready() -> void:
	updata_disply()

func turn_preview():
	$ColorRect.hide()

func _on_mouse_exited() -> void:
	if _is_preview:
		return
	$ColorRect.hide()
	if item == ItemDB.EMPTY:
		return
	get_inv().on_slot_mouse_exit(self)

func _on_mouse_entered() -> void:
	if _is_preview:
		return
	$ColorRect.show()
	if item == ItemDB.EMPTY:
		return
	get_inv().on_slot_mouse_enter(self)

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if self.is_empty():
		return true
	else:
		return false

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if data is Item:
		self.item = data
		updata_disply()
		self.droped = true

func is_empty():
	return self.item == ItemDB.EMPTY

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed == false and not self.is_empty():
				if droped:
					droped = false
					return 
				self.draging = true
				var spreview = self.duplicate()
				spreview.turn_preview()
				spreview._is_preview = true
				spreview.position = - self.get_rect().size/2
				var cc = Control.new()
				cc.add_child(spreview)
				texture_rect.hide()
				self.force_drag(item,cc)

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_DRAG_END:
			if self.draging:
				texture_rect.show()
				self.draging = false
				var success = get_viewport().gui_is_drag_successful()
				if success:
					self.item = ItemDB.EMPTY
					self.updata_disply()
					

func updata_disply():
	$TextureRect.texture = item.icon
