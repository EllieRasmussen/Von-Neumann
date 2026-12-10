extends Node2D
class_name Quad
var size: float
var lvl: int
var stars: Array[Star]
var parent: Quad
var children: Array[Quad]
var root: Quad

var outline: Line2D
func draw_outline() -> void:
	outline = Line2D.new()
	outline.default_color = Color.RED
	outline.width = 100
	outline.add_point(position)
	outline.add_point(position + Vector2(size,0))
	outline.add_point(position + Vector2(size,size))
	outline.add_point(position + Vector2(0,size))
	outline.closed = true
	Globals.viewport_stars.add_child(outline)

#I WISH TO KILL PX AND PY AND ARISE POSITION IN ITS WAKE, BUT OH MY GOD HOW THE FUCK DOES THIS THING WORK? I MADE THIS IN LIKE APRIL. 
func set_quad(px,py,pSize:float,plvl:int,pRoot:Quad,pParent:Quad) -> void:
	position = Vector2(px,py)
	size = pSize
	lvl = plvl
	parent = pParent
	root = pRoot

func get_stars_within_range(star_position: Vector2, radius: float) -> Array[Star]:
	var test_x: float = star_position.x
	var test_y: float = star_position.y
	
	if star_position.x < position.x:
		test_x = position.x
	elif star_position.x > position.x + size:
		test_x = position.x + size
	
	if star_position.y < position.y:
		test_y = position.y
	elif star_position.y > position.y + size:
		test_y = position.y + size
	
	#FIND DISTANCE TO CLOSEST EDGES
	var distX: float = pow(star_position.x - test_x,2)
	var distY: float = pow(star_position.y - test_y,2)
	
	#CALCULATE BOOL INTERSECTS
	var intersects: bool = distX + distY <= pow(radius,2)
	
	if not intersects:
		return []
	elif children.size() == 0:
		var adj: Array[Star]
		for s in stars.size():
			var to_other_star: Vector2 = stars[s].position - star_position
			if pow(to_other_star.x,2) + pow(to_other_star.y,2) <= pow(radius,2):
				adj.append(stars[s])
		return adj
	else:
		var stars_in_range: Array[Star]
		stars_in_range.append_array(children[0].get_stars_within_range(star_position,radius))
		stars_in_range.append_array(children[1].get_stars_within_range(star_position,radius))
		stars_in_range.append_array(children[2].get_stars_within_range(star_position,radius))
		stars_in_range.append_array(children[3].get_stars_within_range(star_position,radius))
		return stars_in_range

func get_leaf_at(pos: Vector2) -> Quad:
	#TOP LEFT
	if pos.x < position.x + size / 2 and pos.y < position.y + size / 2:
		if children[0].children.size() == 0:
			return children[0]
		else:
			return children[0].get_leaf_at(pos)
	#TOP RIGHT
	elif pos.x > position.x + size / 2 and pos.y < position.y + size / 2:
		if children[1].children.size() == 0:
			return children[1]
		else:
			return children[1].get_leaf_at(pos)
	#BOTTOM LEFT
	elif pos.x < position.x + size / 2 and pos.y > position.y + size / 2:
		if children[2].children.size() == 0:
			return children[2]
		else:
			return children[2].get_leaf_at(pos)
	else:
		if children[3].children.size() == 0:
			return children[3]
		else:
			return children[3].get_leaf_at(pos)

func is_in_quad(pStarPos: Vector2) -> bool:
	return pStarPos.x >= position.x and pStarPos.x <= position.x + size and pStarPos.y >= position.y and pStarPos.y <= position.y + size

func add_star(pStar: Star, pRoot: Node2D) -> void:
	if len(children) != 0:
		for q in len(children):
			if children[q].is_in_quad(pStar.position):
					children[q].add_star(pStar,root)
					
	elif len(stars) < 10 or lvl == 20:
		stars.append(pStar)
		
	
	else:
		var top_left = Quad.new()
		var top_right = Quad.new()
		var bottom_left = Quad.new()
		var bottom_right = Quad.new()
		top_left.set_quad(position.x,position.y,size/2,lvl+1,root,self)
		top_right.set_quad(position.x+size/2,position.y,size/2,lvl+1,root,self)
		bottom_left.set_quad(position.x,position.y+size/2,size/2,lvl+1,root,self)
		bottom_right.set_quad(position.x+size/2,position.y+size/2,size/2,lvl+1,root,self)
		children.append(top_left)
		children.append(top_right)
		children.append(bottom_left)
		children.append(bottom_right)
		pRoot.add_child(top_left)
		pRoot.add_child(top_right)
		pRoot.add_child(bottom_left)
		pRoot.add_child(bottom_right)
		
		stars.append(pStar)
		
		for s in len(stars):
			for q in len(children):
				if children[q].is_in_quad(stars[s].position):
					children[q].add_star(stars[s],root)
