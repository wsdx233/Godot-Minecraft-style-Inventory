extends Control

class_name Inv

@onready var tool_tip: Panel = $ToolTip
@onready var rich_text_label: RichTextLabel = $ToolTip/RichTextLabel

func on_slot_mouse_enter(slot:Control):
	
	var text = ""
	var item :Item = slot.item
	if item.name:
		text += "[font_size=32]" + item.name + "[/font_size]"
	if item.desc:
		text += "\n[color=yellow]" + item.desc + "[/color]"
	if item.extral_desc or item.fight_desc:
		text += "\n[color=gray]When handing in main hand:[/color]"
	if item.fight_desc:
		text += "\n[color=green]" + item.fight_desc + "[/color]"
	if item.extral_desc:
		text += "\n[color=blue]" + item.extral_desc + "[/color]"
	
	rich_text_label.text = text
	tool_tip.show()

func on_slot_mouse_exit(slot:Control):
	tool_tip.hide()

func _input(event: InputEvent) -> void:
	const OFFSET = Vector2(32,32)
	tool_tip.global_position = get_global_mouse_position() + OFFSET
