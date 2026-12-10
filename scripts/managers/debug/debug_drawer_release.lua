

DebugDrawerRelease = class(DebugDrawerRelease)

function DebugDrawerRelease:init(line_object, mode)
	self._line_object = line_object
	self._mode = mode
end

function DebugDrawerRelease:reset()
end

function DebugDrawerRelease:line_object()
	return self._line_object
end

function DebugDrawerRelease:line(from, to, color)
end

function DebugDrawerRelease:sphere(center, radius, color, segments, parts)
end

function DebugDrawerRelease:capsule_overlap( position, size, rotation, color )
end

function DebugDrawerRelease:box_sweep(pose, extents, movement_vector, color1, color2)
end

function DebugDrawerRelease:capsule( from, to, radius, color )
end

function DebugDrawerRelease:actor( actor, color, camera_pose )
end

function DebugDrawerRelease:box(pose, extents, color)
end

function DebugDrawerRelease:cone( from, to, radius, color, segements, bars )
end

function DebugDrawerRelease:circle( center, radius, normal, color, segments  )
end

function DebugDrawerRelease:arrow_2d( from, to, color)
end

function DebugDrawerRelease:cylinder( pos1, pos2, radius, color, segments  )
end

function DebugDrawerRelease:vector(position, vector, color)
end

function DebugDrawerRelease:quaternion(position, quaternion, scale)
end

function DebugDrawerRelease:matrix4x4(matrix, scale)
end

function DebugDrawerRelease:unit(unit, color)
end

function DebugDrawerRelease:navigation_mesh_search( mesh )
end

function DebugDrawerRelease:update(world)
end