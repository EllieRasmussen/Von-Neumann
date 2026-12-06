extends FloatingPanel
class_name FloatingPanelStar

@export var lbl_unscanned: Label
@export var lbl_planets: Label
@export var lbl_solids: Label
@export var lbl_liquids: Label
@export var lbl_gasses: Label

var star: Star:
	set(new_val):
		star = new_val
		set_scanned(star.scanned)
		position = star.position + Vector2(1000,0)

func set_scanned(pScanned: bool) -> void:
	lbl_unscanned.visible = not pScanned
	lbl_planets.visible = pScanned
	lbl_solids.visible = pScanned
	lbl_liquids.visible = pScanned
	lbl_gasses.visible = pScanned
