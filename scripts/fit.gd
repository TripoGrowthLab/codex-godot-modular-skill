extends RefCounted

# Use imported PackedScenes. Preserve the GLB's internal node hierarchy.
const DEFAULT := "res://assets/arch.glb"
const TOL := 0.001


static func points(root: Node3D) -> PackedVector3Array:
    var vertices := PackedVector3Array()
    _collect(root, Transform3D.IDENTITY, vertices)
    return vertices


static func _collect(node: Node, parent_xf: Transform3D, vertices: PackedVector3Array) -> void:
    var xf := parent_xf
    if node is Node3D:
        xf = parent_xf * (node as Node3D).transform
    if node is MeshInstance3D and node.mesh != null:
        vertices.append_array(xf * node.mesh.get_faces())
    for child in node.get_children():
        _collect(child, xf, vertices)


static func bounds(vertices: PackedVector3Array) -> AABB:
    if vertices.is_empty():
        return AABB()
    var box := AABB(vertices[0], Vector3.ZERO)
    for vertex in vertices:
        box = box.expand(vertex)
    return box


static func textures(root: Node) -> Dictionary:
    var count := 0
    var complete := 0
    for n in root.find_children("*", "MeshInstance3D", true, false):
        var node := n as MeshInstance3D
        for index in node.mesh.get_surface_count():
            count += 1
            var m := node.get_active_material(index) as StandardMaterial3D
            if m != null and m.albedo_texture != null and m.normal_enabled and m.normal_texture != null and m.roughness_texture != null and m.metallic_texture != null:
                complete += 1
    return {"surfaces": count, "pbr_surfaces": complete, "ok": count > 0 and count == complete}


static func add(parent: Node, node: Node, name: String, root: Node) -> void:
    node.name = name
    parent.add_child(node)
    node.owner = root


static func model(asset: PackedScene, width: float) -> Node3D:
    var instance := asset.instantiate() as Node3D
    if instance == null:
        return null
    # These examples face +X. Godot cameras for this demo look from +Z.
    var pivot := Node3D.new()
    pivot.add_child(instance)
    pivot.rotation.y = -PI * .5
    var box := bounds(points(pivot))
    if not box.has_volume() or box.size.x <= TOL:
        pivot.free()
        return null
    var factor := width / box.size.x
    pivot.scale = Vector3.ONE * factor
    pivot.position = -Vector3(box.get_center().x, box.position.y, box.get_center().z) * factor
    return pivot


static func save_and_reload(scene: Node3D, file: String) -> Node3D:
    var packed := PackedScene.new()
    if packed.pack(scene) != OK or ResourceSaver.save(packed, file) != OK:
        return null
    var loaded := ResourceLoader.load(file, "PackedScene", ResourceLoader.CACHE_MODE_IGNORE) as PackedScene
    if loaded == null:
        return null
    return loaded.instantiate() as Node3D


static func ray(space: PhysicsDirectSpaceState3D, start: Vector3, end: Vector3) -> Dictionary:
    var query := PhysicsRayQueryParameters3D.create(start, end, 1)
    query.hit_back_faces = true
    return space.intersect_ray(query)


const STEP := 2.0
const COUNT := 3


static func assemble(asset: PackedScene) -> Node3D:
    var root := Node3D.new()
    root.name = "Arcade"
    for i in range(COUNT):
        var pivot := model(asset, STEP)
        if pivot == null:
            root.free()
            return null
        var body := StaticBody3D.new()
        add(root, body, "Bay%d" % i, root)
        body.position.x = snappedf((i - 1) * STEP, STEP)
        add(body, pivot, "Pivot", root)
        # Keep the imported scene as a linked instance. Its descendants belong to it.
        pivot.get_child(0).owner = root
        var shape := ConcavePolygonShape3D.new()
        shape.set_faces(points(pivot))
        shape.backface_collision = true
        var collision := CollisionShape3D.new()
        collision.shape = shape
        add(body, collision, "Stone", root)
    # AABB contact alone leaves daylight between the shafts. The two narrow
    # insets back the gaps without changing the repeat distance of each bay.
    for joint in [-1,1]:
        var seam := StaticBody3D.new()
        add(root, seam, "WestInset" if joint < 0 else "EastInset", root)
        seam.position = Vector3(joint, .95, 0)
        var block := MeshInstance3D.new()
        var visual := BoxMesh.new()
        visual.size = Vector3(.14,1.74,.26)
        var trim := StandardMaterial3D.new()
        trim.albedo_color = Color("#ac7956")
        trim.roughness = .8
        visual.material = trim
        block.mesh = visual
        add(seam,block,"Inset",root)
        var volume := BoxShape3D.new()
        volume.size = visual.size
        var shape := CollisionShape3D.new()
        shape.shape = volume
        add(seam,shape,"Shape",root)
    return root


static func section(vertices: PackedVector3Array, height: float) -> Vector2:
    # Intersect each triangle edge with the horizontal sample plane.
    var low := INF
    var high := -INF
    for i in range(0, vertices.size(), 3):
        for j in range(3):
            var a := vertices[i+j]
            var b := vertices[i+(j+1)%3]
            if (a.y <= height and height < b.y) or (b.y <= height and height < a.y):
                var x := lerpf(a.x, b.x, (height - a.y)/(b.y - a.y))
                low = minf(low, x)
                high = maxf(high, x)
    return Vector2(low, high)


static func inspect(root: Node3D, space: PhysicsDirectSpaceState3D) -> Dictionary:
    var maps := {"surfaces":0, "pbr_surfaces":0,"ok":true}
    var boxes: Array[AABB] = []
    var sections: Array[Vector2] = []
    var result := {"ok": true, "triangles": 0, "origins_m": [], "floor_error_m": 0.0,
        "grid_gaps_m": [], "profile_gaps_m_at_0_5": [], "clear_openings": 0, "solid_posts": 0}
    for i in range(COUNT):
        var bay := root.get_node("Bay%d" % i) as StaticBody3D
        var asset_maps := textures(bay)
        maps.ok = maps.ok and asset_maps.ok
        maps.surfaces += asset_maps.surfaces
        maps.pbr_surfaces += asset_maps.pbr_surfaces
        var verts := points(bay)
        var box := bounds(verts)
        if not box.has_volume():
            return {"ok": false, "problem": "empty-geometry"}
        result.triangles += int(verts.size() / 3)
        result.origins_m.append(bay.position.x)
        result.floor_error_m = maxf(result.floor_error_m, absf(box.position.y))
        var slice := section(verts, .5)
        boxes.append(box)
        sections.append(slice)
        result.ok = result.ok and absf(box.size.x-STEP)<TOL and absf(bay.position.x-(i-1)*STEP)<TOL
        var x := bay.position.x
        if ray(space,Vector3(x,.55,2),Vector3(x,.55,-2)).is_empty():
            result.clear_openings += 1
        for dx in [-.78,.78]:
            var hit := ray(space,Vector3(x+dx,.55,2),Vector3(x+dx,.55,-2))
            if hit.get("collider") == bay:
                result.solid_posts += 1
        if i > 0:
            var distance := box.position.x - boxes[i-1].end.x
            result.grid_gaps_m.append(distance)
            var profile := slice.x - sections[i-1].y
            if not is_finite(profile):
                return {"ok": false, "problem": "no-profile-at-probe-height"}
            result.profile_gaps_m_at_0_5.append(profile)
            result.ok = result.ok and absf(distance)<TOL
    result.textures = maps
    result.inset_hits = 0
    result.inset_triangles = 0
    result.uncovered_m_at_0_5 = []
    for index in [0,1]:
        var seam := root.get_node("WestInset" if index==0 else "EastInset") as StaticBody3D
        var trim := points(seam)
        var span := section(trim,.5)
        result.inset_triangles += int(trim.size()/3)
        var unfilled := maxf(0,span.x-sections[index].y)+maxf(0,sections[index+1].x-span.y)
        result.uncovered_m_at_0_5.append(unfilled)
        result.ok = result.ok and unfilled<TOL
        for y in [.25,.85,1.65]:
            var x := seam.position.x
            var hit := ray(space,Vector3(x,y,2),Vector3(x,y,-2))
            if hit.get("collider")==seam:
                result.inset_hits += 1
    result.ok = result.ok and result.inset_hits==6
    result.ok = result.ok and result.floor_error_m<TOL and result.textures.ok and result.clear_openings==COUNT and result.solid_posts==2*COUNT
    return result
