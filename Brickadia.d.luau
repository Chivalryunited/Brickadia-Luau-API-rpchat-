-- Brickadia Luau API

-- Enums

--- Where an aerodynamic surface applies its force: the stabilized options steer
--- only around control axes, AtSurface where the surface is.
declare extern type AerodynamicForceApplication with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- The axis an aerodynamic surface steers, or Fixed for none. Auto picks one from
--- the surface's orientation on the vehicle.
declare extern type AerodynamicSurfaceRole with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- A coordinate axis. Doubling its value gives the matching positive Direction.
declare extern type Axis with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Bit mask of the collision channels a brick responds on.
declare extern type BrickCollision with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number

	--- Whether every flag of Flags is set.
	--- @param Flags The flags to test for.
	--- @return True when all of them are set.
	function Has(self, Flags: BrickCollision): boolean

	--- The flags of both.
	function __add(self, Other: BrickCollision): BrickCollision

	--- These flags without those of Other.
	function __sub(self, Other: BrickCollision): BrickCollision
end

--- The paintable brick materials.
declare extern type BrickMaterial with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- The brick settings `Gate.SetBrickProperty` and `Gate.GetBrickProperty` access.
declare extern type BrickProperty with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Why a function call or loop gate stopped before finishing, or None if it didn't.
declare extern type CallableAbortReason with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Which way a click-mode bearing turns to open, seen from the side its target
--- attaches on.
declare extern type ClickDirection with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Color space for blending and conversion.
declare extern type ColorSpace with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- An axis aligned direction.
declare extern type Direction with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Transition curve for on-screen display text animation.
declare extern type DisplayTextEasing with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Horizontal justification of on-screen display text.
declare extern type DisplayTextJustification with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How a player operates an interactive joint or draggable brick: clicking to
--- toggle, or holding interact and dragging the mouse along an axis.
declare extern type DragAxis with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How a world drop was created.
declare extern type DropCause with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Why a world drop was removed without being picked up.
declare extern type DropRemoveReason with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Easing direction. Ignored when the easing is Linear.
declare extern type EasingDirection with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Easing curve family.
declare extern type EasingFunction with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Whether a light shows with Lumen hardware ray tracing on, off, or both.
declare extern type LightRayTracingVisibility with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Traversal edge type between consecutive navigation waypoints.
declare extern type NavEdgeType with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Current movement state of a bot's navigation path follower.
declare extern type NavMoveStatus with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Status of an async Nav.RequestPath query.
declare extern type NavPathStatus with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Combines direction and rotation into an axis aligned orientation.
declare extern type Orientation with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Which collision channel a player or bot uses.
declare extern type PawnCollisionChannel with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Permission state configured on a role.
declare extern type PermissionState with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Friction preset used by a physics entity.
declare extern type PhysicsFrictionMode with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How items from a pickup are added to a player's inventory.
declare extern type PickupStacking with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Where a projectile spawns on the firing brick face.
declare extern type ProjectileSpawnLocation with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- World reverb preset.
declare extern type ReverbEffect with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How the commanded value chases its target.
declare extern type RigidJointInterpMode with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Outcome of a finished round, reported in `GameMode.RoundResolved`.
declare extern type RoundEndResult with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Whether horizontal input rolls or yaws under a seat's flight controls;
--- horizontal mouse input takes the other axis.
declare extern type SeatAirStrafeControl with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Where a seated player's third-person camera pivots: at the seat, or at the
--- center of its brick grid.
declare extern type SeatCameraOrigin with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Whether a seat's flight controls follow the player's inversion setting or force
--- one axis inverted or not.
declare extern type SeatFlightInvertOverride with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Whether a seat or wheel engine drives with ground or flight controls. Auto flies
--- when an enabled aerodynamic surface shares its grid.
declare extern type SeatMode with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- The collision channel a sweep's hits must also block. NoAdditionalRestriction
--- accepts any hit.
declare extern type SweepCollisionChannel with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Sculpting, styling, and painting modes for TerrainEditor.
declare extern type TerrainEditorMode with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Downward plate offset for terrain brick styles.
declare extern type TerrainPlateOffset with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Vertical step height for terrain brick slopes.
declare extern type TerrainStepHeight with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Bit mask of terrain style fields that a TerrainStyle or TerrainEditor can clear
--- or reset to biome natural.
declare extern type TerrainStyleField with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number

	--- Whether every flag of Flags is set.
	--- @param Flags The flags to test for.
	--- @return True when all of them are set.
	function Has(self, Flags: TerrainStyleField): boolean

	--- The flags of both.
	function __add(self, Other: TerrainStyleField): TerrainStyleField

	--- These flags without those of Other.
	function __sub(self, Other: TerrainStyleField): TerrainStyleField
end

--- Horizontal bump or block width for terrain brick styles.
declare extern type TerrainWidth with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How a label orients relative to the camera.
declare extern type TextFacing with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Surface material. Sets how text is lit and blended.
declare extern type TextMaterial with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Outline style for a TextDisplay label. All modes except None use outlineColor
--- and outlineWidth; hollow modes omit the glyph fill.
declare extern type TextOutline with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Fill shading style applied to the glyph body.
declare extern type TextShading with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Which typeface to render with. Fonts missing a face fall back to their first
--- face.
declare extern type TextTypeface with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Where a thruster pushes its grid: through the center of mass, or at the
--- thruster, which turns it too.
declare extern type ThrusterForceApplication with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- The collision channel a world-space query travels on.
declare extern type TraceChannel with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Bit mask of the object categories a world-space query may hit.
declare extern type TraceTarget with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number

	--- Whether every flag of Flags is set.
	--- @param Flags The flags to test for.
	--- @return True when all of them are set.
	function Has(self, Flags: TraceTarget): boolean

	--- The flags of both.
	function __add(self, Other: TraceTarget): TraceTarget

	--- These flags without those of Other.
	function __sub(self, Other: TraceTarget): TraceTarget
end

--- How a vehicle flies.
declare extern type VehicleFlightHandling with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How a vehicle spreads its ballast mass.
declare extern type VehicleMassDistribution with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- How bots decide to use and fire a weapon.
declare extern type WeaponClass with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- Possible player inputs that can be passed to the weapon each prediction frame.
declare extern type WeaponInput with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number

	--- Whether every flag of Flags is set.
	--- @param Flags The flags to test for.
	--- @return True when all of them are set.
	function Has(self, Flags: WeaponInput): boolean

	--- The flags of both.
	function __add(self, Other: WeaponInput): WeaponInput

	--- These flags without those of Other.
	function __sub(self, Other: WeaponInput): WeaponInput
end

--- Current equip lifecycle state of the weapon (`Inactive` -> `Equipping` ->
--- `Active` -> `Unequipping` -> `Inactive`).
declare extern type WeaponOuterState with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

--- The type of value a wire carries.
declare extern type WireKind with
	--- The value's name. Flags are joined with |.
	read name: string

	--- The value's number.
	read value: number
end

declare Enum: {
	--- Where an aerodynamic surface applies its force: the stabilized options steer
	--- only around control axes, AtSurface where the surface is.
	AerodynamicForceApplication: {
		Stabilized:               AerodynamicForceApplication, -- 0
		AtSurface:                AerodynamicForceApplication, -- 1
		LongitudinallyStabilized: AerodynamicForceApplication, -- 2
		[number]: AerodynamicForceApplication?,
	},

	--- The axis an aerodynamic surface steers, or Fixed for none. Auto picks one
	--- from the surface's orientation on the vehicle.
	AerodynamicSurfaceRole: {
		Auto:  AerodynamicSurfaceRole, -- 0
		Fixed: AerodynamicSurfaceRole, -- 1
		Pitch: AerodynamicSurfaceRole, -- 2
		Roll:  AerodynamicSurfaceRole, -- 3
		Yaw:   AerodynamicSurfaceRole, -- 4
		[number]: AerodynamicSurfaceRole?,
	},

	--- A coordinate axis. Doubling its value gives the matching positive Direction.
	Axis: {
		X: Axis, -- 0
		Y: Axis, -- 1
		Z: Axis, -- 2
		[number]: Axis?,
	},

	--- Bit mask of the collision channels a brick responds on.
	BrickCollision: {
		None:        BrickCollision, -- 0
		Player1:     BrickCollision, -- 1
		Player2:     BrickCollision, -- 2
		Player3:     BrickCollision, -- 4
		Player4:     BrickCollision, -- 8
		Weapon:      BrickCollision, -- 16
		Interaction: BrickCollision, -- 32
		Physics:     BrickCollision, -- 64
		All:         BrickCollision, -- 127
		[number]: BrickCollision?,
	},

	--- The paintable brick materials.
	BrickMaterial: {
		Plastic:            BrickMaterial, -- 0
		Glass:              BrickMaterial, -- 1
		TranslucentPlastic: BrickMaterial, -- 2
		Glow:               BrickMaterial, -- 3
		Lantern:            BrickMaterial, -- 4
		Metal:              BrickMaterial, -- 5
		Hologram:           BrickMaterial, -- 6
		[number]: BrickMaterial?,
	},

	--- The brick settings `Gate.SetBrickProperty` and `Gate.GetBrickProperty`
	--- access.
	BrickProperty: {
		Visible:              BrickProperty, -- 0
		Color:                BrickProperty, -- 1
		Material:             BrickProperty, -- 2
		MaterialOpacity:      BrickProperty, -- 3
		AllCollision:         BrickProperty, -- 4
		PlayerCollision:      BrickProperty, -- 5
		Player2Collision:     BrickProperty, -- 6
		Player3Collision:     BrickProperty, -- 7
		Player4Collision:     BrickProperty, -- 8
		WeaponCollision:      BrickProperty, -- 9
		InteractionCollision: BrickProperty, -- 10
		PhysicsCollision:     BrickProperty, -- 11
		[number]: BrickProperty?,
	},

	--- Why a function call or loop gate stopped before finishing, or None if it
	--- didn't.
	CallableAbortReason: {
		None:                 CallableAbortReason, -- 0
		--- The callable board is missing its entry gate or cannot be executed.
		InvalidPlan:          CallableAbortReason, -- 1
		--- The target array or map variable is missing or no longer live.
		InvalidCollection:    CallableAbortReason, -- 2
		--- A counting loop's index overflowed 64-bit integer bounds.
		Overflow:             CallableAbortReason, -- 3
		--- The iterated array or map was modified during the loop.
		CollectionModified:   CallableAbortReason, -- 4
		--- The callable attempted to invoke a board that is already active on the
		--- call stack.
		Recursion:            CallableAbortReason, -- 5
		--- The execution exceeded the per-invocation wire work budget.
		WorkLimitExceeded:    CallableAbortReason, -- 6
		--- The call exceeded the maximum callable nesting depth.
		NestingLimitExceeded: CallableAbortReason, -- 7
		[number]: CallableAbortReason?,
	},

	--- Which way a click-mode bearing turns to open, seen from the side its target
	--- attaches on.
	ClickDirection: {
		CounterClockwise: ClickDirection, -- 0
		Clockwise:        ClickDirection, -- 1
		--- Whichever way swings what is attached away from the character that
		--- clicked.
		InteractSide:     ClickDirection, -- 2
		[number]: ClickDirection?,
	},

	--- Color space for blending and conversion.
	ColorSpace: {
		Linear: ColorSpace, -- 0
		Srgb:   ColorSpace, -- 1
		Oklab:  ColorSpace, -- 2
		Hsv:    ColorSpace, -- 3
		[number]: ColorSpace?,
	},

	--- An axis aligned direction.
	Direction: {
		X_Positive: Direction, -- 0
		X_Negative: Direction, -- 1
		Y_Positive: Direction, -- 2
		Y_Negative: Direction, -- 3
		Z_Positive: Direction, -- 4
		Z_Negative: Direction, -- 5
		[number]: Direction?,
	},

	--- Transition curve for on-screen display text animation.
	DisplayTextEasing: {
		Linear:    DisplayTextEasing, -- 0
		EaseIn:    DisplayTextEasing, -- 1
		EaseOut:   DisplayTextEasing, -- 2
		EaseInOut: DisplayTextEasing, -- 3
		[number]: DisplayTextEasing?,
	},

	--- Horizontal justification of on-screen display text.
	DisplayTextJustification: {
		Left:   DisplayTextJustification, -- 0
		Center: DisplayTextJustification, -- 1
		Right:  DisplayTextJustification, -- 2
		[number]: DisplayTextJustification?,
	},

	--- How a player operates an interactive joint or draggable brick: clicking to
	--- toggle, or holding interact and dragging the mouse along an axis.
	DragAxis: {
		--- Pushing the mouse away and pulling it back.
		Vertical:   DragAxis, -- 0
		--- Moving the mouse left and right.
		Horizontal: DragAxis, -- 1
		--- Either: up and right count one way, down and left the other.
		Both:       DragAxis, -- 2
		--- No hold: interacting toggles it between its two ends.
		Click:      DragAxis, -- 3
		[number]: DragAxis?,
	},

	--- How a world drop was created.
	DropCause: {
		--- Dropped intentionally by a character from their inventory or weapon
		--- resources.
		Throw:    DropCause, -- 0
		--- Scattered when a character died.
		Death:    DropCause, -- 1
		--- Dropped at a character's feet when their inventory had no room.
		Overflow: DropCause, -- 2
		--- Dropped from bricks or prefabs removed from the world.
		Taken:    DropCause, -- 3
		--- Spawned directly by a script.
		Script:   DropCause, -- 4
		[number]: DropCause?,
	},

	--- Why a world drop was removed without being picked up.
	DropRemoveReason: {
		--- The drop's lifetime ran out.
		Expired:   DropRemoveReason, -- 0
		--- Removed to stay within the dropper's active drop cap.
		Evicted:   DropRemoveReason, -- 1
		--- Removed when all drops were cleared.
		Cleared:   DropRemoveReason, -- 2
		--- Returned to its dropper by undo or inventory rollback.
		TakenBack: DropRemoveReason, -- 3
		--- Deleted by a script.
		Deleted:   DropRemoveReason, -- 4
		[number]: DropRemoveReason?,
	},

	--- Easing direction. Ignored when the easing is Linear.
	EasingDirection: {
		In:    EasingDirection, -- 0
		Out:   EasingDirection, -- 1
		InOut: EasingDirection, -- 2
		[number]: EasingDirection?,
	},

	--- Easing curve family.
	EasingFunction: {
		Linear:  EasingFunction, -- 0
		Sine:    EasingFunction, -- 1
		Quad:    EasingFunction, -- 2
		Cubic:   EasingFunction, -- 3
		Quart:   EasingFunction, -- 4
		Quint:   EasingFunction, -- 5
		Expo:    EasingFunction, -- 6
		Circ:    EasingFunction, -- 7
		Back:    EasingFunction, -- 8
		Elastic: EasingFunction, -- 9
		Bounce:  EasingFunction, -- 10
		[number]: EasingFunction?,
	},

	--- Whether a light shows with Lumen hardware ray tracing on, off, or both.
	LightRayTracingVisibility: {
		Both:        LightRayTracingVisibility, -- 0
		HWRTOnly:    LightRayTracingVisibility, -- 1
		NonHWRTOnly: LightRayTracingVisibility, -- 2
		[number]: LightRayTracingVisibility?,
	},

	--- Traversal edge type between consecutive navigation waypoints.
	NavEdgeType: {
		Walk: NavEdgeType, -- 0
		Step: NavEdgeType, -- 1
		Jump: NavEdgeType, -- 2
		Drop: NavEdgeType, -- 3
		[number]: NavEdgeType?,
	},

	--- Current movement state of a bot's navigation path follower.
	NavMoveStatus: {
		--- No active movement request.
		Idle:        NavMoveStatus, -- 0
		--- Waiting for an async navigation path query to finish.
		Pending:     NavMoveStatus, -- 1
		--- Actively following a path or steering toward a goal.
		Moving:      NavMoveStatus, -- 2
		--- Reached the requested destination.
		Arrived:     NavMoveStatus, -- 3
		--- Reached the end of a partial path without reaching the full goal.
		Partial:     NavMoveStatus, -- 4
		--- No valid path to the destination exists.
		Unreachable: NavMoveStatus, -- 5
		--- Movement was stopped, timed out, or replaced by another request.
		Cancelled:   NavMoveStatus, -- 6
		[number]: NavMoveStatus?,
	},

	--- Status of an async Nav.RequestPath query.
	NavPathStatus: {
		None:        NavPathStatus, -- 0
		Pending:     NavPathStatus, -- 1
		Complete:    NavPathStatus, -- 2
		Partial:     NavPathStatus, -- 3
		Unreachable: NavPathStatus, -- 4
		[number]: NavPathStatus?,
	},

	--- Combines direction and rotation into an axis aligned orientation.
	Orientation: {
		X_Positive_0:   Orientation, -- 0
		X_Positive_90:  Orientation, -- 1
		X_Positive_180: Orientation, -- 2
		X_Positive_270: Orientation, -- 3
		X_Negative_0:   Orientation, -- 4
		X_Negative_90:  Orientation, -- 5
		X_Negative_180: Orientation, -- 6
		X_Negative_270: Orientation, -- 7
		Y_Positive_0:   Orientation, -- 8
		Y_Positive_90:  Orientation, -- 9
		Y_Positive_180: Orientation, -- 10
		Y_Positive_270: Orientation, -- 11
		Y_Negative_0:   Orientation, -- 12
		Y_Negative_90:  Orientation, -- 13
		Y_Negative_180: Orientation, -- 14
		Y_Negative_270: Orientation, -- 15
		Z_Positive_0:   Orientation, -- 16
		Z_Positive_90:  Orientation, -- 17
		Z_Positive_180: Orientation, -- 18
		Z_Positive_270: Orientation, -- 19
		Z_Negative_0:   Orientation, -- 20
		Z_Negative_90:  Orientation, -- 21
		Z_Negative_180: Orientation, -- 22
		Z_Negative_270: Orientation, -- 23
		[number]: Orientation?,
	},

	--- Which collision channel a player or bot uses.
	PawnCollisionChannel: {
		Channel1: PawnCollisionChannel, -- 0
		Channel2: PawnCollisionChannel, -- 1
		Channel3: PawnCollisionChannel, -- 2
		Channel4: PawnCollisionChannel, -- 3
		[number]: PawnCollisionChannel?,
	},

	--- Permission state configured on a role.
	PermissionState: {
		Allowed:   PermissionState, -- 0
		Forbidden: PermissionState, -- 1
		Unchanged: PermissionState, -- 2
		[number]: PermissionState?,
	},

	--- Friction preset used by a physics entity.
	PhysicsFrictionMode: {
		LowFrictionTire:  PhysicsFrictionMode, -- 0
		HighFrictionTire: PhysicsFrictionMode, -- 1
		[number]: PhysicsFrictionMode?,
	},

	--- How items from a pickup are added to a player's inventory.
	PickupStacking: {
		--- Fills existing stacks of the same item first, then creates new stacks
		--- for the remainder.
		FillStacks:  PickupStacking, -- 0
		--- Creates new stacks without merging into existing ones.
		NewStacks:   PickupStacking, -- 1
		--- Creates at most one new stack, capped at the item's max stack size.
		SingleStack: PickupStacking, -- 2
		[number]: PickupStacking?,
	},

	--- Where a projectile spawns on the firing brick face.
	ProjectileSpawnLocation: {
		--- Spawn at the center of the brick face in the firing direction.
		FaceCenter:        ProjectileSpawnLocation, -- 0
		--- Spawn at a uniformly random point on the brick face in the firing
		--- direction.
		RandomPointInFace: ProjectileSpawnLocation, -- 1
		[number]: ProjectileSpawnLocation?,
	},

	--- World reverb preset.
	ReverbEffect: {
		Default:      ReverbEffect, -- 0
		SmallRoom:    ReverbEffect, -- 1
		LongHallway:  ReverbEffect, -- 2
		ExteriorEcho: ReverbEffect, -- 3
		[number]: ReverbEffect?,
	},

	--- How the commanded value chases its target.
	RigidJointInterpMode: {
		--- Jump to the target instantly.
		Snap:   RigidJointInterpMode, -- 0
		--- Constant-speed move toward the target (`maxSpeed`), hard stop. Sharp
		--- corner on retarget.
		Linear: RigidJointInterpMode, -- 1
		--- Critically damped: eases to the target without overshoot, stays smooth
		--- on retarget.
		Smooth: RigidJointInterpMode, -- 2
		[number]: RigidJointInterpMode?,
	},

	--- Outcome of a finished round, reported in `GameMode.RoundResolved`.
	RoundEndResult: {
		PlayerWon: RoundEndResult, -- 0
		TeamWon:   RoundEndResult, -- 1
		Draw:      RoundEndResult, -- 2
		MixedWon:  RoundEndResult, -- 3
		[number]: RoundEndResult?,
	},

	--- Whether horizontal input rolls or yaws under a seat's flight controls;
	--- horizontal mouse input takes the other axis.
	SeatAirStrafeControl: {
		Roll: SeatAirStrafeControl, -- 0
		Yaw:  SeatAirStrafeControl, -- 1
		[number]: SeatAirStrafeControl?,
	},

	--- Where a seated player's third-person camera pivots: at the seat, or at the
	--- center of its brick grid.
	SeatCameraOrigin: {
		Seat:       SeatCameraOrigin, -- 0
		GridCenter: SeatCameraOrigin, -- 1
		[number]: SeatCameraOrigin?,
	},

	--- Whether a seat's flight controls follow the player's inversion setting or
	--- force one axis inverted or not.
	SeatFlightInvertOverride: {
		UsePlayerSetting: SeatFlightInvertOverride, -- 0
		NotInverted:      SeatFlightInvertOverride, -- 1
		Inverted:         SeatFlightInvertOverride, -- 2
		[number]: SeatFlightInvertOverride?,
	},

	--- Whether a seat or wheel engine drives with ground or flight controls. Auto
	--- flies when an enabled aerodynamic surface shares its grid.
	SeatMode: {
		--- Uses air controls when an enabled aerodynamic surface is on the same
		--- grid, otherwise ground controls.
		Auto:           SeatMode, -- 0
		--- Uses ground vehicle controls with the camera following the seat's
		--- rotation.
		Ground:         SeatMode, -- 1
		--- Uses ground vehicle controls with the camera decoupled from the seat's
		--- rotation.
		GroundUnlocked: SeatMode, -- 2
		--- Uses flight controls with mouse steering and aircraft camera follow.
		Air:            SeatMode, -- 3
		[number]: SeatMode?,
	},

	--- The collision channel a sweep's hits must also block.
	--- NoAdditionalRestriction accepts any hit.
	SweepCollisionChannel: {
		Physics:                 SweepCollisionChannel, -- 0
		Weapon:                  SweepCollisionChannel, -- 1
		Interaction:             SweepCollisionChannel, -- 2
		Tool:                    SweepCollisionChannel, -- 3
		Player1:                 SweepCollisionChannel, -- 4
		Player2:                 SweepCollisionChannel, -- 5
		Player3:                 SweepCollisionChannel, -- 6
		Player4:                 SweepCollisionChannel, -- 7
		NoAdditionalRestriction: SweepCollisionChannel, -- 8
		[number]: SweepCollisionChannel?,
	},

	--- Sculpting, styling, and painting modes for TerrainEditor.
	TerrainEditorMode: {
		--- Carves a sphere out of the terrain.
		Dig:        TerrainEditorMode, -- 0
		--- Places a sphere of terrain.
		Fill:       TerrainEditorMode, -- 1
		--- Restores a sphere to the generated terrain, clearing edits, styles, and
		--- removed foliage.
		Wipe:       TerrainEditorMode, -- 2
		--- Raises the ground along normal.
		Pull:       TerrainEditorMode, -- 3
		--- Lowers the ground along normal.
		Push:       TerrainEditorMode, -- 4
		--- Moves the ground toward the plane through target (or center when unset)
		--- across normal.
		Flatten:    TerrainEditorMode, -- 5
		--- Moves the ground toward the local fitted surface under the brush.
		Smooth:     TerrainEditorMode, -- 6
		--- Adds ridged noise along normal, controlled by seed.
		Roughen:    TerrainEditorMode, -- 7
		--- Carves ridged cracks along normal, controlled by seed.
		Crack:      TerrainEditorMode, -- 8
		--- Lowers the ground along normal while pinching inward by pinch.
		Crease:     TerrainEditorMode, -- 9
		--- Raises the ground along normal into a ridge while pinching inward by
		--- pinch.
		Ridge:      TerrainEditorMode, -- 10
		--- Cuts the ground sharply inward along normal.
		Sharpen:    TerrainEditorMode, -- 11
		--- Raises the ground sharply to a point along normal.
		RaiseSharp: TerrainEditorMode, -- 12
		--- Draws the ground inward toward the line through center along direction.
		Pinch:      TerrainEditorMode, -- 13
		--- Pushes the ground outward away from the line through center along
		--- direction.
		Magnify:    TerrainEditorMode, -- 14
		--- Applies style shape overrides without moving the ground.
		Shape:      TerrainEditorMode, -- 15
		--- Resets style fields (styleReset, defaulting to AllShape) back to biome
		--- natural without moving the ground.
		ResetShape: TerrainEditorMode, -- 16
		--- Paints the terrain with paintColor (mapped to the nearest server palette
		--- color) without moving the ground.
		Paint:      TerrainEditorMode, -- 17
		[number]: TerrainEditorMode?,
	},

	--- Downward plate offset for terrain brick styles.
	TerrainPlateOffset: {
		--- No downward plate offset.
		None:            TerrainPlateOffset, -- 0
		--- Sinks bricks 1 plate below surrounding ground.
		DownOnePlate:    TerrainPlateOffset, -- 1
		--- Sinks bricks 3 plates below surrounding ground.
		DownThreePlates: TerrainPlateOffset, -- 2
		--- Sinks bricks 8 plates below surrounding ground.
		DownEightPlates: TerrainPlateOffset, -- 3
		[number]: TerrainPlateOffset?,
	},

	--- Vertical step height for terrain brick slopes.
	TerrainStepHeight: {
		--- 1 plate tall per step.
		OnePlate:     TerrainStepHeight, -- 0
		--- 3 plates tall per step.
		ThreePlates:  TerrainStepHeight, -- 1
		--- 6 plates tall per step.
		SixPlates:    TerrainStepHeight, -- 2
		--- 12 plates tall per step.
		TwelvePlates: TerrainStepHeight, -- 3
		[number]: TerrainStepHeight?,
	},

	--- Bit mask of terrain style fields that a TerrainStyle or TerrainEditor can
	--- clear or reset to biome natural.
	TerrainStyleField: {
		--- No style fields.
		None:        TerrainStyleField, -- 0
		--- Roughness bumpiness (0..7 plates).
		Bumpiness:   TerrainStyleField, -- 1
		--- Horizontal bump width (grain).
		BumpWidth:   TerrainStyleField, -- 2
		--- Whole-block quantization size.
		BlockSize:   TerrainStyleField, -- 4
		--- Scattered stalks or grass flag.
		Scattered:   TerrainStyleField, -- 8
		--- Vertical slope step height.
		StepHeight:  TerrainStyleField, -- 16
		--- Ramps vs square steps toggle.
		Ramps:       TerrainStyleField, -- 32
		--- Smooth tiles top finish toggle.
		Tiles:       TerrainStyleField, -- 64
		--- Downward plate offset (sink).
		PlateOffset: TerrainStyleField, -- 128
		--- Flowers on studs toggle.
		Flowers:     TerrainStyleField, -- 256
		--- Painted color override.
		Paint:       TerrainStyleField, -- 512
		--- Every shape field (everything except Paint).
		AllShape:    TerrainStyleField, -- 511
		--- Every style field including Paint.
		All:         TerrainStyleField, -- 1023
		[number]: TerrainStyleField?,
	},

	--- Horizontal bump or block width for terrain brick styles.
	TerrainWidth: {
		--- 1 stud wide.
		OneStud:    TerrainWidth, -- 0
		--- 2 studs wide.
		TwoStuds:   TerrainWidth, -- 1
		--- 4 studs wide.
		FourStuds:  TerrainWidth, -- 2
		--- 8 studs wide.
		EightStuds: TerrainWidth, -- 3
		[number]: TerrainWidth?,
	},

	--- How a label orients relative to the camera.
	TextFacing: {
		--- Fixed on the brick face; never turns toward the camera.
		None:    TextFacing, -- 0
		--- Faces the camera directly. The brick face is ignored.
		Full:    TextFacing, -- 1
		--- Stays flat on the brick face but spins so the text reads toward the
		--- camera.
		InPlane: TextFacing, -- 2
		--- Spins about its horizontal axis to face the camera.
		Axial:   TextFacing, -- 3
		[number]: TextFacing?,
	},

	--- Surface material. Sets how text is lit and blended.
	TextMaterial: {
		--- Fullbright; ignores scene lighting. materialSlider is unused.
		Unlit:              TextMaterial, -- 0
		--- Decal recolors the surface under it without altering its lighting.
		--- materialSlider sets strength.
		Graffiti:           TextMaterial, -- 1
		--- Lit plastic shaded like brick plastic; materialSlider is unused.
		Plastic:            TextMaterial, -- 2
		--- Lit metal; materialSlider is roughness, from mirror (0) to dull (10).
		Metallic:           TextMaterial, -- 3
		--- Lit emissive; materialSlider sets glow intensity.
		Glow:               TextMaterial, -- 4
		--- Translucent plastic; materialSlider sets opacity.
		TranslucentPlastic: TextMaterial, -- 5
		--- Like brick glass: white specular surface with tinted transmission;
		--- materialSlider sets clarity.
		Glass:              TextMaterial, -- 6
		--- Internally lit emissive with glowing saturated edges; materialSlider
		--- sets glow intensity.
		Lantern:            TextMaterial, -- 7
		[number]: TextMaterial?,
	},

	--- Outline style for a TextDisplay label. All modes except None use
	--- outlineColor and outlineWidth; hollow modes omit the glyph fill.
	TextOutline: {
		--- Fill only, no outline.
		None:           TextOutline, -- 0
		--- Outline inset inside the glyph edge; fill shrinks, silhouette unchanged.
		Inlined:        TextOutline, -- 1
		--- Outline grown outside the glyph edge; fill unchanged.
		Outlined:       TextOutline, -- 2
		--- Inset outline ring only, no fill.
		HollowInlined:  TextOutline, -- 3
		--- Outer outline ring only, no fill.
		HollowOutlined: TextOutline, -- 4
		[number]: TextOutline?,
	},

	--- Fill shading style applied to the glyph body.
	TextShading: {
		--- Flat fill, no bevel.
		None:          TextShading, -- 0
		--- Straight single bevel (flat cut).
		Chamfer:       TextShading, -- 1
		--- Round single bevel.
		Fillet:        TextShading, -- 2
		--- Straight symmetric bevel (triangular ridge).
		DoubleChamfer: TextShading, -- 3
		--- Round symmetric bevel (smooth bead).
		DoubleFillet:  TextShading, -- 4
		--- Round single bevel with a fixed 4 px band.
		Rounded:       TextShading, -- 5
		[number]: TextShading?,
	},

	--- Which typeface to render with. Fonts missing a face fall back to their first
	--- face.
	TextTypeface: {
		Regular:    TextTypeface, -- 0
		Bold:       TextTypeface, -- 1
		Italic:     TextTypeface, -- 2
		BoldItalic: TextTypeface, -- 3
		[number]: TextTypeface?,
	},

	--- Where a thruster pushes its grid: through the center of mass, or at the
	--- thruster, which turns it too.
	ThrusterForceApplication: {
		CenterOfMass: ThrusterForceApplication, -- 0
		AtThruster:   ThrusterForceApplication, -- 1
		[number]: ThrusterForceApplication?,
	},

	--- The collision channel a world-space query travels on.
	TraceChannel: {
		--- No trace channel: the query matches object types against targets alone.
		None:             TraceChannel, -- 0
		--- Solid brick collision; what physics and world traces collide with.
		Brick:            TraceChannel, -- 1
		--- Bricks with attached components, such as gates and ports.
		BrickComponent:   TraceChannel, -- 2
		--- Interactable bricks; used for proximity discovery.
		BrickInteractive: TraceChannel, -- 3
		--- Bricks with joint components; used for manipulator attachment.
		BrickJoint:       TraceChannel, -- 4
		--- Bricks with touch event bindings.
		BrickTouch:       TraceChannel, -- 5
		--- Aimed interaction; what the crosshair interact trace hits.
		Interaction:      TraceChannel, -- 6
		--- Players in collision group 1, the default.
		Player1:          TraceChannel, -- 7
		--- Players in collision group 2.
		Player2:          TraceChannel, -- 8
		--- Players in collision group 3.
		Player3:          TraceChannel, -- 9
		--- Players in collision group 4.
		Player4:          TraceChannel, -- 10
		--- Projectile hit detection.
		Projectile:       TraceChannel, -- 11
		--- Explosion and radial damage queries.
		RadialDamage:     TraceChannel, -- 12
		--- Building tool aim traces.
		Tool:             TraceChannel, -- 13
		--- Line of sight; what blocks visibility.
		Visibility:       TraceChannel, -- 14
		--- Weather occlusion; what blocks precipitation.
		Weather:          TraceChannel, -- 15
		[number]: TraceChannel?,
	},

	--- Bit mask of the object categories a world-space query may hit.
	TraceTarget: {
		--- Matches no object categories.
		None:         TraceTarget, -- 0
		--- Brick grids, tested per brick.
		Brick:        TraceTarget, -- 1
		--- Simulating physics bodies.
		PhysicsBody:  TraceTarget, -- 2
		--- Item and ammo pickups.
		Pickup:       TraceTarget, -- 4
		--- Players in collision group 1, the default.
		Player1:      TraceTarget, -- 8
		--- Players in collision group 2.
		Player2:      TraceTarget, -- 16
		--- Players in collision group 3.
		Player3:      TraceTarget, -- 32
		--- Players in collision group 4.
		Player4:      TraceTarget, -- 64
		--- Live projectiles.
		Projectile:   TraceTarget, -- 128
		--- Water body volumes.
		Water:        TraceTarget, -- 256
		--- Movable non-physics world objects.
		WorldDynamic: TraceTarget, -- 512
		--- Static world geometry and the map.
		WorldStatic:  TraceTarget, -- 1024
		--- Player-dropped items lying in the world.
		Drop:         TraceTarget, -- 2048
		--- Every object category.
		All:          TraceTarget, -- 4095
		[number]: TraceTarget?,
	},

	--- How a vehicle flies.
	VehicleFlightHandling: {
		--- Flight relies directly on thrusters, gyroscopes, and aerodynamic
		--- surfaces without arcade assistance.
		Physical: VehicleFlightHandling, -- 0
		--- Adds assisted flight rate control, air grip, and air braking on top of
		--- physical forces.
		Arcade:   VehicleFlightHandling, -- 1
		[number]: VehicleFlightHandling?,
	},

	--- How a vehicle spreads its ballast mass.
	VehicleMassDistribution: {
		--- Concentrates ballast mass tightly for lower rotational inertia.
		Compact:       VehicleMassDistribution, -- 0
		--- Spreads ballast mass across the vehicle's bounds for higher rotational
		--- inertia.
		VehicleBounds: VehicleMassDistribution, -- 1
		[number]: VehicleMassDistribution?,
	},

	--- How bots decide to use and fire a weapon.
	WeaponClass: {
		--- Automatic or continuous-fire ranged weapon.
		Rifle:      WeaponClass, -- 0
		--- Semi-automatic or single-shot ranged weapon.
		SingleShot: WeaponClass, -- 1
		--- Melee weapon.
		Sword:      WeaponClass, -- 2
		--- Thrown weapon, such as grenades or dynamite.
		Throwable:  WeaponClass, -- 3
		[number]: WeaponClass?,
	},

	--- Possible player inputs that can be passed to the weapon each prediction
	--- frame.
	WeaponInput: {
		None:          WeaponInput, -- 0
		PrimaryFire:   WeaponInput, -- 1
		SecondaryFire: WeaponInput, -- 2
		Reload:        WeaponInput, -- 4
		Inspect:       WeaponInput, -- 8
		[number]: WeaponInput?,
	},

	--- Current equip lifecycle state of the weapon (`Inactive` -> `Equipping` ->
	--- `Active` -> `Unequipping` -> `Inactive`).
	WeaponOuterState: {
		--- Holstered in inventory and not currently wielded.
		Inactive:    WeaponOuterState, -- 0
		--- Playing its equip transition before becoming active.
		Equipping:   WeaponOuterState, -- 1
		--- Playing its unequip transition before becoming inactive.
		Unequipping: WeaponOuterState, -- 2
		--- Fully equipped and running its inner state machine.
		Active:      WeaponOuterState, -- 3
		[number]: WeaponOuterState?,
	},

	--- The type of value a wire carries.
	WireKind: {
		Bool:      WireKind, -- 0
		Integer:   WireKind, -- 1
		Double:    WireKind, -- 2
		Color:     WireKind, -- 3
		Vector:    WireKind, -- 4
		Rotator:   WireKind, -- 5
		Quat:      WireKind, -- 6
		String:    WireKind, -- 7
		Enum:      WireKind, -- 8
		Object:    WireKind, -- 9
		Brick:     WireKind, -- 10
		Component: WireKind, -- 11
		Exec:      WireKind, -- 12
		[number]: WireKind?,
	},
}

-- Math

--- An sRGB color stored as red, green, blue, and alpha channels from 0 through 255.
declare extern type ByteColor with
	--- The red channel, from 0 through 255.
	r: number

	--- The green channel, from 0 through 255.
	g: number

	--- The blue channel, from 0 through 255.
	b: number

	--- The alpha channel, from 0 through 255.
	a: number

	--- Adds corresponding channels in Other or adds Scalar to every channel, then
	--- clamps each result to 255.
	function __add(self, Other: ByteColor | number): ByteColor

	__add: (Scalar: number, Other: ByteColor) -> ByteColor

	--- Subtracts corresponding channels in Other or subtracts Scalar from every
	--- channel, then clamps each result to zero.
	function __sub(self, Other: ByteColor | number): ByteColor

	__sub: (Scalar: number, Other: ByteColor) -> ByteColor

	--- Multiplies normalized corresponding channels in Other or multiplies every
	--- channel by Scalar.
	function __mul(self, Other: ByteColor | number): ByteColor

	__mul: (Scalar: number, Other: ByteColor) -> ByteColor

	--- Divides by normalized channels in Other or by Scalar and clamps each result
	--- from zero through 255.
	function __div(self, Other: ByteColor | number): ByteColor

	__div: (Scalar: number, Other: ByteColor) -> ByteColor

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: ByteColor): boolean

	--- Interpolates to Other in linear color space and converts the result to sRGB.
	function Lerp(self, other: ByteColor, alpha: number): ByteColor

	--- Converts this sRGB color to linear color space.
	function ToColor(self): Color

	--- Dequantizes each channel directly without applying the sRGB transfer
	--- function.
	function ToColorRaw(self): Color

	--- Returns this color as an RRGGBBAA hexadecimal string.
	function ToHex(self): string

	--- Returns a copy with Alpha replacing the alpha channel.
	function WithAlpha(self, alpha: number): ByteColor
end

declare extern type ByteColorConstructor with
	--- Creates a ByteColor. Omitted arguments use the type's defaults.
	function __call(self, r: number?, g: number?, b: number?, a: number?): ByteColor

	--- Creates a ByteColor from a hex string (RGB, RGBA, RRGGBB, or RRGGBBAA, with
	--- optional leading #).
	function __call(self, hex: string): ByteColor

	--- Opaque white (255, 255, 255, 255).
	read white: ByteColor

	--- Opaque black (0, 0, 0, 255).
	read black: ByteColor

	--- Fully transparent black (0, 0, 0, 0).
	read transparent: ByteColor

	--- Opaque red (255, 0, 0, 255).
	read red: ByteColor

	--- Opaque green (0, 255, 0, 255).
	read green: ByteColor

	--- Opaque blue (0, 0, 255, 255).
	read blue: ByteColor

	--- Opaque yellow (255, 255, 0, 255).
	read yellow: ByteColor

	--- Opaque cyan (0, 255, 255, 255).
	read cyan: ByteColor

	--- Opaque magenta (255, 0, 255, 255).
	read magenta: ByteColor

	--- Creates an sRGB color from a hexadecimal string.
	read FromHex: (hex: string) -> ByteColor
end

--- Creates a ByteColor. Omitted arguments use the type's defaults.
declare ByteColor: ByteColorConstructor

--- A linear RGBA color with floating-point channels.
declare extern type Color with
	--- The linear red channel.
	r: number

	--- The linear green channel.
	g: number

	--- The linear blue channel.
	b: number

	--- The linear alpha channel.
	a: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Color | number): Color

	__add: (Scalar: number, Other: Color) -> Color

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Color | number): Color

	__sub: (Scalar: number, Other: Color) -> Color

	--- Multiplies each channel by Other's corresponding channel or by a scalar.
	function __mul(self, Other: Color | number): Color

	__mul: (Scalar: number, Other: Color) -> Color

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Color | number): Color

	__div: (Scalar: number, Other: Color) -> Color

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Color): boolean

	--- Returns self with every component negated.
	function __unm(self): Color

	--- Clamps every channel to the inclusive range from Min through Max.
	--- @param min Defaults to 0.0.
	--- @param max Defaults to 1.0.
	function Clamp(self, min: number?, max: number?): Color

	--- Returns a copy desaturated by Amount from zero through one.
	function Desaturate(self, amount: number): Color

	--- Returns the four-dimensional Euclidean distance to Other.
	function Dist(self, other: Color): number

	--- Returns whether every channel matches Other within Tolerance.
	--- @param tolerance Defaults to 0.0001.
	function Equals(self, other: Color, tolerance: number?): boolean

	--- Interprets the channels as hue, saturation, and value and converts them to
	--- linear RGB.
	function HsvToRgb(self): Color

	--- Returns whether the RGB channels are all effectively black.
	function IsAlmostBlack(self): boolean

	--- Linearly interpolates every channel toward Other.
	function Lerp(self, other: Color, alpha: number): Color

	--- Interpolates toward Other through HSV color space.
	function LerpHsv(self, other: Color, alpha: number): Color

	--- Interpolates toward Other through the Oklab color space.
	function LerpOklab(self, other: Color, alpha: number): Color

	--- Returns the perceptually weighted luminance.
	function Luminance(self): number

	--- Returns the largest channel value.
	function Max(self): number

	--- Returns the smallest channel value.
	function Min(self): number

	--- Interprets the channels as Oklab and converts them to linear RGB.
	function OklabToRgb(self): Color

	--- Converts linear RGB channels to hue, saturation, and value.
	function RgbToHsv(self): Color

	--- Converts linear RGB channels to the Oklab color space.
	function RgbToOklab(self): Color

	--- Quantizes this color to eight-bit channels with optional sRGB conversion.
	--- @param sRGB Defaults to true.
	function ToByteColor(self, sRGB: boolean?): ByteColor

	--- Quantizes this color and returns it as an RRGGBBAA hexadecimal string.
	--- @param sRGB Defaults to true.
	function ToHex(self, sRGB: boolean?): string

	--- Returns a copy with Alpha replacing the alpha channel.
	function WithAlpha(self, alpha: number): Color
end

declare extern type ColorConstructor with
	--- Creates a Color. Omitted arguments use the type's defaults.
	function __call(self, r: number?, g: number?, b: number?, a: number?): Color

	--- Opaque white (1, 1, 1, 1).
	read white: Color

	--- Opaque black (0, 0, 0, 1).
	read black: Color

	--- Fully transparent black (0, 0, 0, 0).
	read transparent: Color

	--- Opaque red (1, 0, 0, 1).
	read red: Color

	--- Opaque green (0, 1, 0, 1).
	read green: Color

	--- Opaque blue (0, 0, 1, 1).
	read blue: Color

	--- Opaque yellow (1, 1, 0, 1).
	read yellow: Color

	--- Opaque cyan (0, 1, 1, 1).
	read cyan: Color

	--- Opaque magenta (1, 0, 1, 1).
	read magenta: Color

	--- Creates a linear color from an sRGB hexadecimal string.
	read FromHex: (hex: string) -> Color

	--- Creates a linear color from hue in degrees and normalized saturation, value,
	--- and alpha.
	--- @param alpha Defaults to 1.0.
	read FromHsv: (
		hue: number,
		saturation: number,
		value: number,
		alpha: number?
	) -> Color
end

--- Creates a Color. Omitted arguments use the type's defaults.
declare Color: ColorConstructor

--- A quaternion representing a three-dimensional rotation.
declare extern type Quat with
	--- The X component of the quaternion.
	x: number

	--- The Y component of the quaternion.
	y: number

	--- The Z component of the quaternion.
	z: number

	--- The W component of the quaternion.
	w: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Quat | number): Quat

	__add: (Scalar: number, Other: Quat) -> Quat

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Quat | number): Quat

	__sub: (Scalar: number, Other: Quat) -> Quat

	--- Composes self with Other; Other is applied first.
	function __mul(self, Other: Quat | number): Quat

	__mul: (Scalar: number, Other: Quat) -> Quat

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Quat | number): Quat

	__div: (Scalar: number, Other: Quat) -> Quat

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Quat): boolean

	--- Returns self with every component negated.
	function __unm(self): Quat

	--- Returns the rotation angle in radians.
	function Angle(self): number

	--- Returns the angular distance to Other in radians.
	function AngularDist(self, other: Quat): number

	--- Returns the unit rotation axis.
	function Axis(self): Vector3

	--- Returns the component-wise dot product with Other.
	function Dot(self, other: Quat): number

	--- Returns whether this quaternion and Other represent equal rotations within
	--- Tolerance.
	--- @param tolerance Defaults to 0.0001.
	function Equals(self, other: Quat, tolerance: number?): boolean

	--- Converts this quaternion to Euler angles in degrees.
	function Euler(self): Vector3

	--- Returns the quaternion exponential.
	function Exp(self): Quat

	--- Returns the rotated forward axis.
	function Forward(self): Vector3

	--- Returns the inverse of this unit quaternion.
	function Inverse(self): Quat

	--- Returns whether this normalized quaternion represents no rotation.
	--- @param tolerance Defaults to 0.00000001.
	function IsIdentity(self, tolerance: number?): boolean

	--- Returns whether this quaternion has unit length.
	function IsNormalized(self): boolean

	--- Returns the Euclidean length of this quaternion.
	function Len(self): number

	--- Returns the squared length without calculating a square root.
	function LenSq(self): number

	--- Returns the natural logarithm of this unit quaternion.
	function Log(self): Quat

	--- Returns a normalized copy, or identity when the quaternion is too small.
	--- @param tolerance Defaults to 0.00000001.
	function Normalized(self, tolerance: number?): Quat

	--- Returns the rotated right axis.
	function Right(self): Vector3

	--- Rotates Vector by this quaternion.
	function Rotate(self, vector: Vector3): Vector3

	--- Converts this quaternion to an axis scaled by its angle in radians.
	function RotationVector(self): Vector3

	--- Converts this quaternion to pitch, yaw, and roll angles.
	function Rotator(self): Rotator

	--- Returns the equivalent quaternion with the shortest arc to Other.
	function ShortestArc(self, other: Quat): Quat

	--- Spherically interpolates to Other along the shortest path.
	function Slerp(self, other: Quat, alpha: number): Quat

	--- Spherically interpolates to Other without selecting the shortest path.
	function SlerpFullPath(self, other: Quat, alpha: number): Quat

	--- Returns the twist angle around unit Axis in radians.
	function TwistAngle(self, axis: Vector3): number

	--- Rotates Vector by the inverse of this quaternion.
	function Unrotate(self, vector: Vector3): Vector3

	--- Returns the rotated up axis.
	function Up(self): Vector3
end

declare extern type QuatConstructor with
	--- Creates a Quat. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?, z: number?, w: number?): Quat

	--- The identity value.
	read identity: Quat

	--- Creates a rotation of Angle radians around unit Axis.
	read FromAxisAngle: (axis: Vector3, angle: number) -> Quat

	--- Creates the shortest rotation carrying From onto To.
	read FromTo: (from: Vector3, to: Vector3) -> Quat
end

--- Creates a Quat. Omitted arguments use the type's defaults.
declare Quat: QuatConstructor

--- A three-dimensional rotation stored as pitch, yaw, and roll angles in degrees.
declare extern type Rotator with
	--- The rotation around the Y axis, in degrees.
	pitch: number

	--- The rotation around the Z axis, in degrees.
	yaw: number

	--- The rotation around the X axis, in degrees.
	roll: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Rotator | number): Rotator

	__add: (Scalar: number, Other: Rotator) -> Rotator

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Rotator | number): Rotator

	__sub: (Scalar: number, Other: Rotator) -> Rotator

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Rotator | number): Rotator

	__mul: (Scalar: number, Other: Rotator) -> Rotator

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Rotator | number): Rotator

	__div: (Scalar: number, Other: Rotator) -> Rotator

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Rotator): boolean

	--- Returns self with every component negated.
	function __unm(self): Rotator

	--- Returns each angle wrapped to the range from zero through 360 degrees.
	function Clamp(self): Rotator

	--- Returns whether the component angles match Other within Tolerance degrees.
	--- @param tolerance Defaults to 0.0001.
	function Equals(self, other: Rotator, tolerance: number?): boolean

	--- Returns whether this and Other represent the same orientation within
	--- Tolerance radians.
	--- @param tolerance Defaults to 0.0001.
	function EqualsOrientation(self, other: Rotator, tolerance: number?): boolean

	--- Returns the Euler angles as roll, pitch, and yaw.
	function Euler(self): Vector3

	--- Returns the forward direction of this rotation.
	function Forward(self): Vector3

	--- Returns the inverse rotation.
	function Inverse(self): Rotator

	--- Returns whether this rotation is within Tolerance degrees of zero.
	--- @param tolerance Defaults to 0.0001.
	function IsNearlyZero(self, tolerance: number?): boolean

	--- Interpolates to Other along the shortest component-angle path.
	function Lerp(self, other: Rotator, alpha: number): Rotator

	--- Interpolates the raw component angles to Other.
	function LerpFullPath(self, other: Rotator, alpha: number): Rotator

	--- Returns the equivalent shortest-route rotation with angles in -180 through
	--- 180 degrees.
	function Normalized(self): Rotator

	--- Converts this rotation to a quaternion.
	function Quat(self): Quat

	--- Returns the right direction of this rotation.
	function Right(self): Vector3

	--- Rotates Vector by this rotation.
	function Rotate(self, vector: Vector3): Vector3

	--- Rotates Vector by the inverse of this rotation.
	function Unrotate(self, vector: Vector3): Vector3

	--- Returns the up direction of this rotation.
	function Up(self): Vector3
end

declare extern type RotatorConstructor with
	--- Creates a Rotator. Omitted arguments use the type's defaults.
	function __call(self, pitch: number?, yaw: number?, roll: number?): Rotator

	--- Every component set to zero.
	read zero: Rotator

	--- Creates a rotation whose forward axis points along Direction.
	read FromDirection: (direction: Vector3) -> Rotator
end

--- Creates a Rotator. Omitted arguments use the type's defaults.
declare Rotator: RotatorConstructor

--- A three-dimensional transform composed of position, rotation, and scale.
declare extern type Transform with
	--- The transform's position (translation).
	position: Vector3

	--- The transform's rotation.
	rotation: Quat

	--- The transform's scale along each local axis.
	scale: Vector3

	--- Composes self with Other; self is applied first.
	function __mul(self, Other: Transform): Transform

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Transform): boolean

	--- Blends this transform toward Other.
	function Blend(self, other: Transform, alpha: number): Transform

	--- Returns the product of the three scale components.
	function Determinant(self): number

	--- Returns whether translation, rotation, and scale match Other within
	--- Tolerance.
	--- @param tolerance Defaults to 0.0001.
	function Equals(self, other: Transform, tolerance: number?): boolean

	--- Returns the transformed unit forward axis.
	function Forward(self): Vector3

	--- Returns the inverse transform.
	function Inverse(self): Transform

	--- Transforms Position from the transformed space back into local space.
	function InverseTransformPos(self, position: Vector3): Vector3

	--- Inverse-transforms Position by rotation and translation without scale.
	function InverseTransformPosNoScale(self, position: Vector3): Vector3

	--- Transforms Rotation back out of this transform's space.
	function InverseTransformRotation(self, rotation: Quat): Quat

	--- Inverse-transforms Vector by scale and rotation without translation.
	function InverseTransformVector(self, vector: Vector3): Vector3

	--- Inverse-transforms Vector by rotation without scale or translation.
	function InverseTransformVectorNoScale(self, vector: Vector3): Vector3

	--- Returns the largest absolute scale component.
	function MaxAxisScale(self): number

	--- Returns the smallest absolute scale component.
	function MinAxisScale(self): number

	--- Returns this transform relative to Other.
	function RelativeTo(self, other: Transform): Transform

	--- Returns Other relative to this transform.
	function RelativeToReverse(self, other: Transform): Transform

	--- Returns the transformed unit right axis.
	function Right(self): Vector3

	--- Converts this transform's rotation to pitch, yaw, and roll angles.
	function Rotator(self): Rotator

	--- Transforms Position by scale, rotation, and translation.
	function TransformPos(self, position: Vector3): Vector3

	--- Transforms Position by rotation and translation without scale.
	function TransformPosNoScale(self, position: Vector3): Vector3

	--- Transforms Rotation into this transform's space.
	function TransformRotation(self, rotation: Quat): Quat

	--- Transforms Vector by scale and rotation without translation.
	function TransformVector(self, vector: Vector3): Vector3

	--- Transforms Vector by rotation without scale or translation.
	function TransformVectorNoScale(self, vector: Vector3): Vector3

	--- Returns the transformed unit up axis.
	function Up(self): Vector3
end

declare extern type TransformConstructor with
	--- Creates a Transform. Omitted arguments use the type's defaults.
	function __call(
		self,
		position: Vector3?,
		rotation: Quat?,
		scale: Vector3?
	): Transform

	--- The identity value.
	read identity: Transform
end

--- Creates a Transform. Omitted arguments use the type's defaults.
declare Transform: TransformConstructor

--- A two-dimensional vector with double-precision components.
declare extern type Vector2 with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector2 | number): Vector2

	__add: (Scalar: number, Other: Vector2) -> Vector2

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector2 | number): Vector2

	__sub: (Scalar: number, Other: Vector2) -> Vector2

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector2 | number): Vector2

	__mul: (Scalar: number, Other: Vector2) -> Vector2

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Vector2 | number): Vector2

	__div: (Scalar: number, Other: Vector2) -> Vector2

	--- Returns the component-wise quotient with Other rounded down, or divides
	--- every component by Scalar rounded down.
	function __idiv(self, Other: Vector2 | number): Vector2

	__idiv: (Scalar: number, Other: Vector2) -> Vector2

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector2): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector2

	--- Rounds each component up to the nearest integer.
	function Ceil(self): Vector2i

	--- Returns the two-dimensional scalar cross product with Other.
	function Cross(self, other: Vector2): number

	--- Returns the Euclidean distance from this vector to Other.
	function Dist(self, other: Vector2): number

	--- Returns the squared distance to Other without calculating a square root.
	function DistSq(self, other: Vector2): number

	--- Returns the dot product of this vector and Other.
	function Dot(self, other: Vector2): number

	--- Rounds each component down to the nearest integer.
	function Floor(self): Vector2i

	--- Returns whether every component is within Tolerance of zero.
	--- @param tolerance Defaults to 0.0001.
	function IsNearlyZero(self, tolerance: number?): boolean

	--- Returns the Euclidean length of this vector.
	function Len(self): number

	--- Returns the squared length without calculating a square root.
	function LenSq(self): number

	--- Linearly interpolates from this vector to Other without clamping Alpha.
	function Lerp(self, other: Vector2, alpha: number): Vector2

	--- Returns a unit-length copy, or zero when the vector is shorter than
	--- Tolerance.
	--- @param tolerance Defaults to 0.00000001.
	function Normalized(self, tolerance: number?): Vector2

	--- Returns this vector rotated 90 degrees counterclockwise.
	function Perpendicular(self): Vector2

	--- Rounds each component to the nearest integer.
	function Round(self): Vector2i
end

declare extern type Vector2Constructor with
	--- Creates a Vector2. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?): Vector2

	--- Every component set to zero.
	read zero: Vector2

	--- Every component set to one.
	read one: Vector2

	--- The unit vector along the positive X axis.
	read xAxis: Vector2

	--- The unit vector along the positive Y axis.
	read yAxis: Vector2
end

--- Creates a Vector2. Omitted arguments use the type's defaults.
declare Vector2: Vector2Constructor

--- A two-dimensional vector with signed 32-bit integer components.
declare extern type Vector2i with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector2i | number): Vector2i

	__add: (Scalar: number, Other: Vector2i) -> Vector2i

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector2i | number): Vector2i

	__sub: (Scalar: number, Other: Vector2i) -> Vector2i

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector2i | number): Vector2i

	__mul: (Scalar: number, Other: Vector2i) -> Vector2i

	--- Returns the truncating component-wise quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar.
	function __div(self, Other: Vector2i | number): Vector2i

	__div: (Scalar: number, Other: Vector2i) -> Vector2i

	--- Returns the floored component-wise integer quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar rounded down.
	function __idiv(self, Other: Vector2i | number): Vector2i

	__idiv: (Scalar: number, Other: Vector2i) -> Vector2i

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector2i): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector2i

	--- Converts this integer vector to floating-point components.
	function ToVector2(self): Vector2
end

declare extern type Vector2iConstructor with
	--- Creates a Vector2i. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?): Vector2i

	--- Every component set to zero.
	read zero: Vector2i

	--- Every component set to one.
	read one: Vector2i
end

--- Creates a Vector2i. Omitted arguments use the type's defaults.
declare Vector2i: Vector2iConstructor

--- A three-dimensional vector with double-precision components.
declare extern type Vector3 with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- The Z component.
	z: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector3 | number): Vector3

	__add: (Scalar: number, Other: Vector3) -> Vector3

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector3 | number): Vector3

	__sub: (Scalar: number, Other: Vector3) -> Vector3

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector3 | number): Vector3

	__mul: (Scalar: number, Other: Vector3) -> Vector3

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Vector3 | number): Vector3

	__div: (Scalar: number, Other: Vector3) -> Vector3

	--- Returns the component-wise quotient with Other rounded down, or divides
	--- every component by Scalar rounded down.
	function __idiv(self, Other: Vector3 | number): Vector3

	__idiv: (Scalar: number, Other: Vector3) -> Vector3

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector3): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector3

	--- Rounds each component up to the nearest integer.
	function Ceil(self): Vector3i

	--- Returns the cross product of this vector and Other.
	function Cross(self, other: Vector3): Vector3

	--- Returns the Euclidean distance from this vector to Other.
	function Dist(self, other: Vector3): number

	--- Returns the squared distance to Other without calculating a square root.
	function DistSq(self, other: Vector3): number

	--- Returns the dot product of this vector and Other.
	function Dot(self, other: Vector3): number

	--- Rounds each component down to the nearest integer.
	function Floor(self): Vector3i

	--- Returns whether every component is within Tolerance of zero.
	--- @param tolerance Defaults to 0.0001.
	function IsNearlyZero(self, tolerance: number?): boolean

	--- Returns the Euclidean length of this vector.
	function Len(self): number

	--- Returns the squared length without calculating a square root.
	function LenSq(self): number

	--- Linearly interpolates from this vector to Other without clamping Alpha.
	function Lerp(self, other: Vector3, alpha: number): Vector3

	--- Returns a unit-length copy, or zero when the vector is shorter than
	--- Tolerance.
	--- @param tolerance Defaults to 0.00000001.
	function Normalized(self, tolerance: number?): Vector3

	--- Projects this vector onto Target. Target can be any length.
	function ProjectOn(self, target: Vector3): Vector3

	--- Projects this vector onto a unit-length Normal.
	function ProjectOnNormal(self, normal: Vector3): Vector3

	--- Reflects this vector across a unit-length Normal.
	function Reflect(self, normal: Vector3): Vector3

	--- Rounds each component to the nearest integer.
	function Round(self): Vector3i
end

declare extern type Vector3Constructor with
	--- Creates a Vector3. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?, z: number?): Vector3

	--- Every component set to zero.
	read zero: Vector3

	--- Every component set to one.
	read one: Vector3

	--- The positive Z direction.
	read up: Vector3

	--- The negative Z direction.
	read down: Vector3

	--- The positive X direction.
	read forward: Vector3

	--- The negative X direction.
	read backward: Vector3

	--- The positive Y direction.
	read right: Vector3

	--- The negative Y direction.
	read left: Vector3

	--- The unit vector along the positive X axis.
	read xAxis: Vector3

	--- The unit vector along the positive Y axis.
	read yAxis: Vector3

	--- The unit vector along the positive Z axis.
	read zAxis: Vector3
end

--- Creates a Vector3. Omitted arguments use the type's defaults.
declare Vector3: Vector3Constructor

--- A three-dimensional vector with signed 32-bit integer components.
declare extern type Vector3i with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- The Z component.
	z: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector3i | number): Vector3i

	__add: (Scalar: number, Other: Vector3i) -> Vector3i

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector3i | number): Vector3i

	__sub: (Scalar: number, Other: Vector3i) -> Vector3i

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector3i | number): Vector3i

	__mul: (Scalar: number, Other: Vector3i) -> Vector3i

	--- Returns the truncating component-wise quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar.
	function __div(self, Other: Vector3i | number): Vector3i

	__div: (Scalar: number, Other: Vector3i) -> Vector3i

	--- Returns the floored component-wise integer quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar rounded down.
	function __idiv(self, Other: Vector3i | number): Vector3i

	__idiv: (Scalar: number, Other: Vector3i) -> Vector3i

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector3i): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector3i

	--- Converts this integer vector to floating-point components.
	function ToVector3(self): Vector3
end

declare extern type Vector3iConstructor with
	--- Creates a Vector3i. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?, z: number?): Vector3i

	--- Every component set to zero.
	read zero: Vector3i

	--- Every component set to one.
	read one: Vector3i
end

--- Creates a Vector3i. Omitted arguments use the type's defaults.
declare Vector3i: Vector3iConstructor

--- A four-dimensional vector with double-precision components.
declare extern type Vector4 with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- The Z component.
	z: number

	--- The W component.
	w: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector4 | number): Vector4

	__add: (Scalar: number, Other: Vector4) -> Vector4

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector4 | number): Vector4

	__sub: (Scalar: number, Other: Vector4) -> Vector4

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector4 | number): Vector4

	__mul: (Scalar: number, Other: Vector4) -> Vector4

	--- Returns the component-wise quotient with Other, or divides every component
	--- by nonzero Scalar.
	function __div(self, Other: Vector4 | number): Vector4

	__div: (Scalar: number, Other: Vector4) -> Vector4

	--- Returns the component-wise quotient with Other rounded down, or divides
	--- every component by Scalar rounded down.
	function __idiv(self, Other: Vector4 | number): Vector4

	__idiv: (Scalar: number, Other: Vector4) -> Vector4

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector4): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector4

	--- Returns the Euclidean distance from this vector to Other.
	function Dist(self, other: Vector4): number

	--- Returns the squared distance to Other without calculating a square root.
	function DistSq(self, other: Vector4): number

	--- Returns the dot product of this vector and Other.
	function Dot(self, other: Vector4): number

	--- Returns whether every component is within Tolerance of zero.
	--- @param tolerance Defaults to 0.0001.
	function IsNearlyZero(self, tolerance: number?): boolean

	--- Returns the Euclidean length of this vector.
	function Len(self): number

	--- Returns the squared length without calculating a square root.
	function LenSq(self): number

	--- Linearly interpolates from this vector to Other without clamping Alpha.
	function Lerp(self, other: Vector4, alpha: number): Vector4

	--- Returns a unit-length copy, or zero when the vector is shorter than
	--- Tolerance.
	--- @param tolerance Defaults to 0.00000001.
	function Normalized(self, tolerance: number?): Vector4
end

declare extern type Vector4Constructor with
	--- Creates a Vector4. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?, z: number?, w: number?): Vector4

	--- Every component set to zero.
	read zero: Vector4

	--- Every component set to one.
	read one: Vector4

	--- The unit vector along the positive X axis.
	read xAxis: Vector4

	--- The unit vector along the positive Y axis.
	read yAxis: Vector4

	--- The unit vector along the positive Z axis.
	read zAxis: Vector4

	--- The unit vector along the positive W axis.
	read wAxis: Vector4
end

--- Creates a Vector4. Omitted arguments use the type's defaults.
declare Vector4: Vector4Constructor

--- A four-dimensional vector with signed 32-bit integer components.
declare extern type Vector4i with
	--- The X component.
	x: number

	--- The Y component.
	y: number

	--- The Z component.
	z: number

	--- The W component.
	w: number

	--- Returns the component-wise sum with Other, or adds Scalar to every
	--- component.
	function __add(self, Other: Vector4i | number): Vector4i

	__add: (Scalar: number, Other: Vector4i) -> Vector4i

	--- Returns the component-wise difference with Other, or subtracts Scalar from
	--- every component.
	function __sub(self, Other: Vector4i | number): Vector4i

	__sub: (Scalar: number, Other: Vector4i) -> Vector4i

	--- Returns the component-wise product with Other, or every component multiplied
	--- by Scalar.
	function __mul(self, Other: Vector4i | number): Vector4i

	__mul: (Scalar: number, Other: Vector4i) -> Vector4i

	--- Returns the truncating component-wise quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar.
	function __div(self, Other: Vector4i | number): Vector4i

	__div: (Scalar: number, Other: Vector4i) -> Vector4i

	--- Returns the floored component-wise integer quotient with nonzero Other, or
	--- divides every component by nonzero integer Scalar rounded down.
	function __idiv(self, Other: Vector4i | number): Vector4i

	__idiv: (Scalar: number, Other: Vector4i) -> Vector4i

	--- Returns whether every component of self and Other is equal.
	function __eq(self, Other: Vector4i): boolean

	--- Returns self with every component negated.
	function __unm(self): Vector4i
end

declare extern type Vector4iConstructor with
	--- Creates a Vector4i. Omitted arguments use the type's defaults.
	function __call(self, x: number?, y: number?, z: number?, w: number?): Vector4i

	--- Every component set to zero.
	read zero: Vector4i

	--- Every component set to one.
	read one: Vector4i
end

--- Creates a Vector4i. Omitted arguments use the type's defaults.
declare Vector4i: Vector4iConstructor


-- Async

--- Runs functions in their own coroutines now, on the next scheduler tick or after
--- a delay.
declare task: {
	--- Yields until a later scheduler tick after at least seconds. Omitted or
	--- negative seconds use zero.
	--- @param seconds How long to wait, in seconds; must be finite.
	wait: (seconds: number?) -> (),

	--- Starts callback immediately when possible and returns its coroutine.
	--- @typeparam A... The argument types callback takes.
	--- @typeparam R... The types callback returns, which task.await hands back.
	--- @param callback The function to run in a new coroutine.
	--- @param ... The arguments passed to callback.
	--- @return The coroutine running callback.
	spawn: <A..., R...>(callback: (A...) -> R..., A...) -> thread,

	--- Schedules callback for the next scheduler tick and returns its
	--- coroutine.
	--- @typeparam A... The argument types callback takes.
	--- @typeparam R... The types callback returns, which task.await hands back.
	--- @param callback The function to run in a new coroutine.
	--- @param ... The arguments passed to callback.
	--- @return The coroutine that will run callback.
	defer: <A..., R...>(callback: (A...) -> R..., A...) -> thread,

	--- Schedules callback after at least seconds and returns its coroutine.
	--- Negative seconds use zero.
	--- @typeparam A... The argument types callback takes.
	--- @typeparam R... The types callback returns, which task.await hands back.
	--- @param seconds How long to wait before running callback, in seconds; must be
	--- finite.
	--- @param callback The function to run in a new coroutine.
	--- @param ... The arguments passed to callback.
	--- @return The coroutine that will run callback.
	delay: <A..., R...>(seconds: number, callback: (A...) -> R..., A...) -> thread,

	--- Runs callback every seconds, first once seconds have passed.
	--- @param seconds The time between runs, in seconds; must be finite.
	--- @param callback The function to run. It receives the number of the run, from 1.
	--- @param count How many times to run; without it the repeat never ends.
	--- @return A handle coroutine representing the repeating schedule; pass it to `task.cancel` to stop repeating.
	every: (seconds: number, callback: (run: number) -> (), count: number?) -> thread,

	--- Cancels thread; code awaiting it receives a cancellation error.
	--- @param thread The coroutine to cancel.
	cancel: (thread: thread) -> (),

	--- Cancels every scheduled task and active waiter of the calling package.
	cancelAll: () -> (),

	--- Yields until thread finishes, then returns its results or propagates
	--- its error.
	--- @param thread The coroutine to wait for; not the calling one.
	--- @return The values thread's function returned.
	await: (thread: thread) -> ...any,

	--- Yields until all threads finish. Returns nothing and propagates the
	--- first error.
	--- @param ... The coroutines to wait for; at least one.
	join: (...thread) -> (),

	--- Yields until one thread finishes, cancels the others, and returns its
	--- results or propagates its error.
	--- @param ... The coroutines to race; at least one.
	--- @return The values the first coroutine to finish returned.
	race: (...thread) -> ...any,

	--- Awaits thread for at most seconds. Cancels it and raises an error on timeout.
	--- @param thread The coroutine to wait for; not the calling one.
	--- @param seconds The longest time to wait, in seconds; must be finite.
	--- @return The values thread's function returned.
	timeout: (thread: thread, seconds: number) -> ...any,

	--- Returns false while pending; otherwise returns true, success, and the
	--- results or error.
	--- @param thread The coroutine to check.
	--- @return Whether thread has finished, failed or been cancelled.
	--- @return Whether it finished without an error; nil while it is pending.
	--- @return Its results on success, or the error value on failure.
	poll: (thread: thread) -> (boolean, boolean?, ...any),
}
--- A registered Brickadia permission tag name (e.g. `"BR.Permission.TP"`).
export type Permission = "BR.Permission.MultiClient" | "BR.Permission.Fly" | "BR.Permission.Fly.Ghost" | "BR.Permission.Flashlight" | "BR.Permission.SelfDestruct" | "BR.Permission.Sprint" | "BR.Permission.FreezeCamera" | "BR.Permission.GrabObjects" | "BR.Permission.SpawnItems" | "BR.Permission.DeleteItems" | "BR.Permission.MoveItems" | "BR.Permission.DropItems" | "BR.Permission.SpawnBricks" | "BR.Permission.EditServerSettings" | "BR.Permission.EditEnvironment" | "BR.Permission.EditTerrainSettings" | "BR.Permission.ClearTerrain" | "BR.Permission.EditRoles" | "BR.Permission.GrantRoles" | "BR.Permission.Kick" | "BR.Permission.Ban" | "BR.Permission.TP" | "BR.Permission.TP.Others" | "BR.Permission.Chat" | "BR.Permission.VoiceChat" | "BR.Permission.AlwaysSwitchTeam" | "BR.Permission.EditGameMode" | "BR.Permission.BuilderMode" | "BR.Permission.KillBots" | "BR.Permission.LoadWorld" | "BR.Permission.LoadWorld.FromServer" | "BR.Permission.ManageServerWorldFiles" | "BR.Permission.InstallMods" | "BR.Permission.SaveWorldWithoutBuilding" | "BR.Permission.AlwaysSave" | "BR.Permission.Building" | "BR.Permission.ClearBricks" | "BR.Permission.ClearBricks.Others" | "BR.Permission.FreezeEntities" | "BR.Permission.FreezeEntities.Others" | "BR.Permission.IgnoreTrust" | "BR.Permission.Building.EditPublic" | "BR.Permission.Building.XRay" | "BR.Permission.Building.BuildOutsideBuildZones" | "BR.Permission.PlaceAdminGates" | "BR.Permission.Prefabs" | "BR.Permission.Prefabs.LoadFromClient" | "BR.Permission.BuildLimitBypass.Prefabs" | "BR.Permission.BuildLimitBypass.PrefabTimeout" | "BR.Permission.Building.Selector" | "BR.Permission.BuildLimitBypass.Selector" | "BR.Permission.BuildLimitBypass.SelectorTimeout" | "BR.Permission.PreserveOwnership" | "BR.Permission.Building.Selector.Split" | "BR.Permission.Building.Selector.Group" | "BR.Permission.Building.Applicator" | "BR.Permission.BuildLimitBypass.Applicator" | "BR.Permission.Building.Applicator.EditBricks" | "BR.Permission.Building.Applicator.EditEntities" | "BR.Permission.Building.MarkIndestructible" | "BR.Permission.Building.Resizer" | "BR.Permission.Building.Manipulator" | "BR.Permission.Building.Connector" | "BR.Permission.Building.Connector.EditWires" | "BR.Permission.Building.Placer" | "BR.Permission.Building.Placer.PlaceBricks" | "BR.Permission.Building.Placer.PlaceEntities" | "BR.Permission.BuildLimitBypass.PlaceBricks" | "BR.Permission.BuildLimitBypass.PlaceEntities" | "BR.Permission.BuildLimitBypass.BrickSize" | "BR.Permission.BuildLimitBypass.PlaceDistance" | "BR.Permission.BuildLimitBypass.EntityCount" | "BR.Permission.Building.Placer.DeleteBricks" | "BR.Permission.Building.Placer.DeleteEntities" | "BR.Permission.Building.Placer.ResizePlace" | "BR.Permission.Building.Placer.ResizePlace.SwitchAxis" | "BR.Permission.Building.Placer.PlaceFloating" | "BR.Permission.Building.Placer.PlaceLocked" | "BR.Permission.Building.Placer.FollowMode" | "BR.Permission.Building.Placer.PrecisionMode" | "BR.Permission.Building.Placer.PickObjects" | "BR.Permission.Building.Placer.PickColors" | "BR.Permission.BuildOnOthersGrids" | "BR.Permission.Building.Hammer" | "BR.Permission.Building.Hammer.DeleteBricks" | "BR.Permission.Building.Hammer.DeleteEntities" | "BR.Permission.Building.Painter" | "BR.Permission.Building.Painter.PaintBricks" | "BR.Permission.Building.Painter.PaintBricks.Fill" | "BR.Permission.Building.Drill" | "BR.Permission.Building.Drill.Pull" | "BR.Permission.Building.Drill.Push" | "BR.Permission.Building.Drill.Flatten" | "BR.Permission.Building.Drill.Smooth" | "BR.Permission.Building.Drill.PlaceInAir" | "BR.Permission.Building.Drill.Roughen" | "BR.Permission.Building.Drill.Crease" | "BR.Permission.Building.Drill.Sharp" | "BR.Permission.Building.Drill.Pinch" | "BR.Permission.Building.Drill.Wipe" | "BR.Permission.Building.Drill.Shape" | "BR.Permission.Building.Painter.PaintTerrain" | "BR.Permission.Building.ViewHiddenBricks" | "BR.Permission.ExecuteLua" | "BR.Permission.SweepEntities" | "BR.Permission.SweepEntities.Others" | "BR.Permission.SweepEntities.OtherPlayers"

--- World brick-owner table index. `0` is the reserved PUBLIC owner.
export type OwnerId = number

--- Persistent Brickadia account GUID, or empty for the PUBLIC owner.
export type UserId = string

--- Name of a server permissions role (e.g. `"Admin"`, `"Moderator"`).
export type RoleName = string

--- Identifier of a prefab asset.
export type PrefabId = string

--- Per-player HUD display text identifier passed to `Player:DisplayText` and
--- `Player:RemoveDisplayText`.
export type DisplayTextId = string

--- Identifier of a bot movement request, matched by `BotAI.MoveFinished`.
export type MoveId = integer

--- Zero-based character inventory slot index.
export type InventorySlot = number

--- A hook that reports something that happened. It has Observe handlers only.
export type Notification<E> = {
	--- Runs later in the same frame after the operation completes (or after a notification fires). Receives a frozen event table that is safe to store.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the Event, a frozen table, each time the hook is raised.
	read Observe: (self: Notification<E>, handler: (event: E) -> ()) -> Subscription,
}

--- A hook for something about to happen. Guards run first and may stop it. Intercept handlers run next and may change it. Observe handlers run afterwards, if it was not stopped.
export type Operation<G, I, E> = {
	--- Runs before Intercept handlers with the original payload. Guards are read-only and may call `:Cancel()` to abort the operation (skipping Intercept and Observe handlers).
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the payload each time the operation is raised.
	read Guard: (self: Operation<G, I, E>, handler: (event: G) -> ()) -> Subscription,
	--- Runs after all guards pass and before the operation takes effect. Handlers can edit writable payload fields or call `:Cancel()`, but cannot make structural world changes. Each handler sees edits made by earlier handlers.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the payload, which it may change or cancel.
	read Intercept: (self: Operation<G, I, E>, handler: (event: I) -> ()) -> Subscription,
	--- Runs later in the same frame after the operation completes (or after a notification fires). Receives a frozen event table that is safe to store.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the Event, a frozen table, each time the hook is raised.
	read Observe: (self: Operation<G, I, E>, handler: (event: E) -> ()) -> Subscription,
}

--- A notification hook that can be narrowed with :Where(filter).
export type FilteredNotification<E, F> = {
	--- Runs later in the same frame after the operation completes (or after a notification fires). Receives a frozen event table that is safe to store.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the Event, a frozen table, each time the hook is raised.
	read Observe: (self: FilteredNotification<E, F>, handler: (event: E) -> ()) -> Subscription,
	--- Narrows this hook to the events whose filterable fields match filter.
	--- @param filter Key-value constraints on the hook's filterable fields.
	read Where: (self: FilteredNotification<E, F>, filter: F) -> FilteredNotification<E, F>,
}

--- An operation hook that can be narrowed with :Where(filter).
export type FilteredOperation<G, I, E, F> = {
	--- Runs before Intercept handlers with the original payload. Guards are read-only and may call `:Cancel()` to abort the operation (skipping Intercept and Observe handlers).
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the payload each time the operation is raised.
	read Guard: (self: FilteredOperation<G, I, E, F>, handler: (event: G) -> ()) -> Subscription,
	--- Runs after all guards pass and before the operation takes effect. Handlers can edit writable payload fields or call `:Cancel()`, but cannot make structural world changes. Each handler sees edits made by earlier handlers.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the payload, which it may change or cancel.
	read Intercept: (self: FilteredOperation<G, I, E, F>, handler: (event: I) -> ()) -> Subscription,
	--- Runs later in the same frame after the operation completes (or after a notification fires). Receives a frozen event table that is safe to store.
	--- Returns a Subscription whose :Disconnect() unsubscribes the handler. Cannot be called inside a guard or Intercept handler.
	--- @param handler Called with the Event, a frozen table, each time the hook is raised.
	read Observe: (self: FilteredOperation<G, I, E, F>, handler: (event: E) -> ()) -> Subscription,
	--- Narrows this hook to the events whose filterable fields match filter.
	--- @param filter Key-value constraints on the hook's filterable fields.
	read Where: (self: FilteredOperation<G, I, E, F>, filter: F) -> FilteredOperation<G, I, E, F>,
}


-- Brickadia

--- The root of every object-backed type. Destroyed objects are falsy and alive is
--- false.
declare extern type Object with
	--- Whether the object still exists.
	read alive: boolean
end

--- A player on the server from joining until leaving. Survives death and respawn.
--- Owns transactions, undo history and brick ownership.
declare extern type Player extends Object with
	--- The player's character, or nil while it has none.
	read character: Character?

	--- The player's display name.
	read displayName: string

	--- Whether this player is the server host.
	read isHost: boolean

	--- The player's chat name color.
	read nameColor: ByteColor

	--- Seconds since the player joined the server.
	read onlineTime: number

	--- The player's brick owner table index, or -1 if unassigned.
	read ownerId: OwnerId

	--- The player's selected paint color.
	read paintColor: ByteColor

	--- The player's selected paint material.
	read paintMaterial: BrickMaterial

	--- The player's selected paint material alpha, from zero through ten.
	read paintMaterialAlpha: number

	--- The player's round-trip ping in milliseconds.
	read ping: number

	--- Every permissions role this player holds.
	read roles: {Role}

	--- The player's current team, or nil if none.
	read team: Team?

	--- The player's permanent account ID.
	read userId: UserId

	--- The player's account user name. Separate from the display name.
	read userName: string

	--- Adds Delta to this player's leaderboard value for Key.
	function AddLeaderboardValue(self, key: string, delta: integer): ()

	--- Creates or updates a persistent rich-text HUD element identified by Id for
	--- this player.
	function DisplayText(
		self,
		id: DisplayTextId,
		text: string,
		options: DisplayText?
	): ()

	--- Returns the effective rule of RuleType for this player (Character > Team >
	--- GameMode), or nil. Always nil for a builder. @typeparam T The game rule
	--- type.
	read EffectiveRule: <T>(self: Player, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Returns this player's leaderboard value for Key, or 0 if unset.
	function GetLeaderboardValue(self, key: string): integer

	--- Grants Role to this player. Returns false for the default or owner role.
	function GrantRole(self, role: Role): boolean

	--- Returns whether this player holds the named permission tag.
	function HasPermission(self, permission: Permission): boolean

	--- Returns whether this player belongs to Role.
	function HasRole(self, role: Role): boolean

	--- Shows a titled hint popup on the player's screen.
	function Hint(self, title: string, text: string): ()

	--- Returns whether this player is trusted by the account with UserId.
	function IsTrustedBy(self, userId: UserId): boolean

	--- Sends a chat message only this player sees.
	function Message(self, message: string): ()

	--- Redoes this player's most recently undone transaction.
	function Redo(self): boolean

	--- Removes the HUD display text identified by Id for this player.
	function RemoveDisplayText(self, id: DisplayTextId): ()

	--- Immediately removes the player's current character and respawns them under
	--- the game mode rules.
	function Respawn(self): ()

	--- Immediately respawns the player at Transform, overriding the team's normal
	--- spawn point.
	function RespawnAt(self, transform: Transform): ()

	--- Revokes Role from this player. Returns false for the default or owner role.
	function RevokeRole(self, role: Role): boolean

	--- Sets this player's leaderboard value for Key.
	function SetLeaderboardValue(self, key: string, value: integer): ()

	--- Moves the player to Team, or the unaffiliated team when nil. Ignores the
	--- builder team.
	--- @param team Defaults to nullptr.
	--- @param respawn Defaults to true.
	--- @param message Defaults to true.
	function SetTeam(self, team: Team?, respawn: boolean?, message: boolean?): ()

	--- Shows a short status message on the player's screen.
	function Status(self, message: string): ()

	--- Undoes this player's most recent transaction.
	function Undo(self): boolean
end

--- A server permissions role.
declare extern type Role extends Object with
	--- The role's color.
	read color: ByteColor

	--- Whether the role displays its color.
	read hasColor: boolean

	--- The role's height in the hierarchy. Higher values take priority.
	read height: number

	--- Whether this is the default role.
	read isDefault: boolean

	--- Whether this is the owner role.
	read isOwner: boolean

	--- Online players holding this role.
	read members: {Player}

	--- The role's name.
	read name: string

	--- Returns the permission state for Permission on this role.
	function GetPermission(self, permission: Permission): PermissionState
end

--- Sky, weather and fog settings.
declare extern type SkyEnvironment extends Object with
	--- Azimuth rotation of the sun across the sky in degrees, in [0, 360].
	sunAngle: number

	--- Size multiplier of the sun disk in [0, 5].
	sunScale: number

	--- Additional size multiplier of the sun at the horizon in [0, 15].
	sunHorizonScaleMultiplier: number

	--- Color of direct sunlight.
	sunlightColor: Color

	--- Sky brightness multiplier in [0, 10] (lower values give stronger shadows).
	skyIntensity: number

	--- Overall color tint of the sky.
	skyColor: Color

	--- Lunar phase in days along the synodic cycle, in [0, 29.53].
	moonPhase: number

	--- Size multiplier of the moon disk in [0, 5].
	moonScale: number

	--- Intensity multiplier of direct moonlight at night in [0, 2].
	moonlightIntensity: number

	--- Color of direct moonlight at night.
	moonlightColor: Color

	--- Brightness of night sky stars in [0, 15].
	starsIntensity: number

	--- Color tint of night sky stars.
	starsColor: Color

	--- Intensity of the night aurora in [0, 1].
	auroraIntensity: number

	--- Wind heading angle in degrees, in [0, 360].
	windDirection: number

	--- Whether close lightning strikes occur during thunderstorms.
	closeLightning: boolean

	--- Rain sound effect volume multiplier in [0, 1].
	rainVolume: number

	--- Close thunder sound effect volume multiplier in [0, 1].
	closeThunderVolume: number

	--- Distant thunder sound effect volume multiplier in [0, 1].
	distantThunderVolume: number

	--- Wind sound effect volume multiplier in [0, 1].
	windVolume: number

	--- Exponential fog density at 0% cloud coverage, in [0.005, 6].
	clearFogDensity: number

	--- Exponential fog density at 100% cloud coverage, in [0.005, 6].
	cloudyFogDensity: number

	--- Fog height falloff at 0% cloud coverage, in [0.01, 5].
	clearFogHeightFalloff: number

	--- Fog height falloff at 100% cloud coverage, in [0.01, 5].
	cloudyFogHeightFalloff: number

	--- Color of atmospheric fog.
	fogColor: Color

	--- Whether the time of day animates automatically for a dynamic day/night
	--- cycle.
	animateTimeOfDay: boolean

	--- Fraction of the sky covered by clouds in [0, 1].
	cloudCoverage: number

	--- Duration of daytime in real-time minutes, in [0.5, 60].
	dayLength: number

	--- Dust effect intensity in [0, 1].
	dust: number

	--- Duration of nighttime in real-time minutes, in [0.5, 60].
	nightLength: number

	--- Rain effect intensity in [0, 1].
	rain: number

	--- Snow effect intensity in [0, 1].
	snow: number

	--- Thunder effect intensity in [0, 1].
	thunder: number

	--- Time of day in hours, in [0, 24].
	timeOfDay: number

	--- Wind intensity in [0, 1], affecting ambient sound and weather particles.
	wind: number
end

--- A sound asset that can be played in the world or on a player's client.
declare extern type Sound extends Object with
	--- Plays the sound in 2D for every client. Volume and Pitch are multipliers
	--- (default 1).
	--- @param volume Defaults to 1.f.
	--- @param pitch Defaults to 1.f.
	function Play2D(self, volume: number?, pitch: number?): ()

	--- Plays the sound in 3D at Position (cm) for every client. Volume and Pitch
	--- are multipliers (default 1).
	--- @param volume Defaults to 1.f.
	--- @param pitch Defaults to 1.f.
	function PlayAt(self, position: Vector3, volume: number?, pitch: number?): ()

	--- Plays the sound in 2D for one player only. Volume and Pitch are multipliers
	--- (default 1); optionally sets a named float parameter when ParamName is
	--- non-empty.
	--- @param volume Defaults to 1.f.
	--- @param pitch Defaults to 1.f.
	--- @param paramValue Defaults to 0.f.
	function PlayForPlayer(
		self,
		player: Player,
		volume: number?,
		pitch: number?,
		paramName: string?,
		paramValue: number?
	): ()
end

--- Space skybox, lighting and gravity settings.
declare extern type SpaceEnvironment extends Object with
	--- Rotation of the space skybox and directional light, in degrees.
	universeRotation: Rotator

	--- Color of the direct light in space.
	universeLightColor: Color

	--- Direct light intensity multiplier in [0, 100].
	universeLightIntensity: number

	--- Color of the ambient light in space.
	universeAmbientColor: Color

	--- Ambient light intensity multiplier in [0, 100].
	universeAmbientIntensity: number

	--- Gravity scale multiplier in space in [0, 10].
	universeGravityScale: number

	--- Whether the invisible safety floor in space is enabled.
	universeFloorEnabled: boolean

	--- Texture asset used for the background nebula.
	nebulaTexture: NebulaTexture?

	--- Color tint applied to the nebula.
	nebulaColor: Color

	--- Blend factor in [0, 1] swapping the nebula's red and blue color channels.
	nebulaRedBlueSwap: number

	--- Color saturation multiplier of the nebula in [0, 1].
	nebulaSaturation: number

	--- Contrast exponent of the nebula in [0, 2].
	nebulaPower: number

	--- Brightness multiplier of the nebula in [0, 100] (also fades far stars behind
	--- it).
	nebulaBrightness: number

	--- Texture asset used for the near star layer.
	nearStarsTexture: StarsTexture?

	--- Contrast exponent of the near stars in [1, 2].
	nearStarsPower: number

	--- Brightness multiplier of the near stars in [0, 100].
	nearStarsBrightness: number

	--- Texture asset used for the far star layer.
	farStarsTexture: StarsTexture?

	--- Contrast exponent of the far stars in [1, 2].
	farStarsPower: number

	--- Brightness multiplier of the far stars in [0, 100].
	farStarsBrightness: number
end

--- Controls the Studio map's indoor ceiling lights.
declare extern type StudioEnvironment extends Object with
	--- Whether the living room ceiling light is turned on.
	livingRoomLight: boolean

	--- Whether the kitchen ceiling light is turned on.
	kitchenLight: boolean

	--- Whether the bar ceiling light is turned on.
	barLight: boolean

	--- Whether the pantry ceiling light is turned on.
	pantryLight: boolean
end

--- A game mode team: name, color and members.
declare extern type Team extends Object with
	--- The team's color; white for the unaffiliated team.
	read color: ByteColor

	--- Whether this is the builder mode team.
	read isBuilder: boolean

	--- Whether this is the unaffiliated team.
	read isUnaffiliated: boolean

	--- Every player on the team, regardless of hidden-team visibility rules.
	read members: {Player}

	--- The team's name.
	read name: string

	--- Adds Delta to this team's leaderboard value for Key.
	function AddLeaderboardValue(self, key: string, delta: integer): ()

	--- Adds a team rule of RuleType to this team and returns it, or nil if
	--- rejected. @typeparam T The game rule type.
	read AddRule: <T>(self: Team, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Returns the effective rule of RuleType for this team (team rule first, else
	--- mode-wide rule), or nil. @typeparam T The game rule type.
	read EffectiveRule: <T>(self: Team, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Finds the first rule of RuleType attached directly to this team, or nil.
	--- @typeparam T The game rule type.
	read FindRule: <T>(self: Team, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Returns this team's leaderboard value for Key, or 0 if unset.
	function GetLeaderboardValue(self, key: string): integer

	--- Returns true when this team is hostile to Other under the current game mode
	--- rules.
	function IsHostileTo(self, other: Team): boolean

	--- Sends a chat message to every player on the team.
	function Message(self, message: string): ()

	--- Removes a rule from this team.
	function RemoveRule(self, rule: GameRule): ()

	--- Returns every rule attached directly to this team.
	function Rules(self): {GameRule}

	--- Sets this team's leaderboard value for Key.
	function SetLeaderboardValue(self, key: string, value: integer): ()

	--- Shows a short status message to every player on the team.
	function Status(self, message: string): ()
end

--- Runtime gameplay API for querying and editing a world or bounded terrain with
--- TerrainEditor (separate from the terrain-generation Terrain API used in
--- world.luau and biomes/*.luau).
declare extern type Terrain extends Object with
	--- Names of the active biomes on this terrain, in world script order.
	read biomes: {string}

	--- The brick grid bricks placed on this terrain belong to, or nil if
	--- unavailable.
	read buildGrid: Grid?

	--- Whether this terrain currently has sculpted edits or removed foliage.
	read hasEdits: boolean

	--- Whether this terrain is a bounded island rather than the infinite world
	--- terrain.
	read isBounded: boolean

	--- Transform from this terrain's local frame to world space.
	read transform: Transform

	--- Returns the dominant biome name at world-space `position`, or `nil` if
	--- invalid or outside a bounded terrain's XY bounds.
	function BiomeAt(self, position: Vector3): string?

	--- Clears every sculpted edit and restores removed foliage on this terrain
	--- immediately, bypassing undo.
	function ClearEdits(self): ()

	--- Returns a world-space surface position in the nearest region of `biome` from
	--- `from` (case-insensitive name or label), or `nil` if none is found. Set
	--- `excludeCurrent` to skip `from`'s own region.
	--- @param excludeCurrent Defaults to false.
	function FindBiome(
		self,
		biome: string,
		from: Vector3,
		excludeCurrent: boolean?
	): Vector3?
end

--- Global water plane height and underwater appearance settings.
declare extern type WaterEnvironment extends Object with
	--- Height of the water plane above the ground in cm, in [0, 100000].
	waterHeight: number

	--- Per-channel RGB light absorption coefficients (>= 0) as light passes through
	--- water.
	waterAbsorption: Vector3

	--- Per-channel RGB light scattering coefficients (>= 0) in water.
	waterScattering: Vector3

	--- Underwater fog density in [0, 1].
	waterFogIntensity: number

	--- Ambient color of underwater fog.
	waterFogAmbientColor: Color

	--- Strength multiplier of underwater ambient fog in [0, 10].
	waterFogAmbientScale: number

	--- Color of underwater fog where lit by the sun.
	waterFogScatteringColor: Color

	--- Strength multiplier of underwater fog scattering in [0, 10].
	waterFogScatteringScale: number
end

--- Background ambient sound and world reverb settings.
declare extern type AmbienceEnvironment extends Object with
	--- Background ambient sound type, or nil for none.
	ambienceType: AmbienceType?

	--- Background ambience volume multiplier in [0, 1].
	ambienceVolume: number

	--- World reverb preset applied to all sounds.
	reverbEffect: ReverbEffect
end

--- Content from the catalog: bricks, entity types, ambience and space textures, and
--- component types.
declare extern type Asset extends Object with
	--- The asset's stable id. Content.BrickAsset.Get and Content.Entity.Get lookups
	--- take it. A brick type has its asset's id, and a component type its kind's
	--- name in Component or Gate.
	read name: string
end

--- A pickable looping brick audio track descriptor.
declare extern type Audio extends Asset with
	--- Audio to use.
	read sound: Sound?
end

--- An active AI behavior attached to a bot character. Provides movement, aiming,
--- and item input controls.
declare extern type BotAI extends Object with
	--- Target angular offset applied on top of aim rotation (smoothed every frame).
	aimOffset: Rotator

	--- Maximum turn rate in degrees per second while aiming.
	aimTurnRate: number

	--- Whether this bot is allowed to jump during navigation and recovery.
	canJump: boolean

	--- The bot character controlled by this AI, or nil if detached.
	read character: Character?

	--- Whether the bot is currently crouching.
	crouched: boolean

	--- The character this bot is currently targeting (the same value exposed by
	--- `Component.BotSpawn.focusCharacter`), or `nil`.
	focus: Character?

	--- True when the bot's current control rotation is aligned with its active aim
	--- target.
	read isAimingAtTarget: boolean

	--- Monotonic id of the bot's latest MoveTo, MoveToCharacter, or MoveToRandom
	--- request.
	read moveId: MoveId

	--- Current status of the bot's movement request.
	read moveStatus: NavMoveStatus

	--- Multiplier applied to the bot's walking speed.
	runSpeed: number

	--- The BotSpawn component that created this bot, or nil if spawned without one.
	read spawner: BotSpawn?

	--- World-space position of the spawner's movement target
	--- (`Component.BotSpawn.moveTarget`), or `nil` when unset.
	read spawnerGoal: Vector3?

	--- Seconds between Think hook invocations (clamped to >= 0.02s).
	thinkInterval: number

	--- The BotAI's type class.
	read type: BotAIType

	--- Remaining world-space waypoints along the bot's active navigation path.
	read waypoints: {NavWaypoint}

	--- The weapon currently wielded by the bot, or nil if unarmed or holding a
	--- non-weapon item.
	read weapon: Weapon?

	--- Continuously aims the bot toward Target.
	function AimAtCharacter(self, target: Character): ()

	--- Aims the bot toward a world-space point.
	function AimAtPoint(self, point: Vector3): ()

	--- Returns true when a visibility raycast from the bot's eyes to Point is
	--- unobstructed.
	function CanSee(self, point: Vector3): boolean

	--- Clears any aim override so the bot faces its movement direction.
	function ClearAim(self): ()

	--- Snaps the bot's head back straight ahead.
	function ClearHeadLook(self): ()

	--- Releases all held weapon inputs.
	function ClearItemInputs(self): ()

	--- Attempts to interact with the brick or bot directly in front of the bot's
	--- aim.
	function Interact(self): boolean

	--- Requests a jump on the next tick when allowed and grounded.
	function Jump(self): ()

	--- Tracks Target with the bot's head, or clears head look when nil.
	--- @param target Defaults to nullptr.
	function LookAt(self, target: Character?): ()

	--- Directly steers the bot along a horizontal world direction without navmesh
	--- pathing.
	function MoveInDirection(self, direction: Vector3): ()

	--- Pathfinds and moves the bot to Destination. Returns a monotonic move id.
	function MoveTo(self, destination: Vector3, options: NavMoveOptions?): MoveId

	--- Pathfinds and follows Target, tracking dynamic grids. Returns a monotonic
	--- move id.
	function MoveToCharacter(
		self,
		target: Character,
		options: NavMoveOptions?
	): MoveId

	--- Picks a random reachable point around Origin within [MinRadius, MaxRadius]
	--- in cm and moves there. Returns a monotonic move id.
	function MoveToRandom(
		self,
		origin: Vector3,
		minRadius: number,
		maxRadius: number,
		options: NavMoveOptions?
	): MoveId

	--- Binds a hook subscription to this BotAI so it disconnects automatically when
	--- detached. Returns the subscription.
	function Own(self, subscription: Subscription): Subscription?

	--- Holds the bot's control rotation toward Rotation.
	function SetAimRotation(self, rotation: Rotator): ()

	--- Turns the bot's head to a relative yaw angle in degrees (clamped to [-90,
	--- 90]).
	function SetHeadYaw(self, degrees: number): ()

	--- Presses or releases a weapon input on the bot's held weapon.
	function SetItemInput(self, input: WeaponInput, pressed: boolean): ()

	--- Replaces the bot's held weapon with ItemType, or clears it when nil. Returns
	--- the spawned weapon, or nil.
	--- @param itemType Defaults to nullptr.
	function SetWeapon(self, itemType: ItemType?): Weapon?

	--- Stops any active interaction held by this bot.
	function StopInteract(self): ()

	--- Stops any active path or directional movement.
	function StopMove(self): ()
end

--- A brick asset naming what to place.
declare extern type BrickAsset extends Asset with
end

--- A sized brick type resolved from an asset.
declare extern type BrickType extends Asset with
	--- The asset this type belongs to.
	read asset: BrickAsset

	--- The type's HALF size in grid units (10 = 1 stud, 4 = 1 plate).
	read halfSize: Vector3i
end

--- A custom slash command defined by a content package.
declare extern type ChatCommand extends Object with
end

--- A component type that can be attached to bricks. Provides :Get, :Attach, port
--- constants, and per-type hooks for script components.
declare extern type ComponentType extends Asset with
end

--- The world-object base: grids, players, and physics entities. EntityId is the
--- persistent form of a weak reference.
declare extern type Entity extends Object with
	--- Whether physics simulation is disabled. Static grids are always frozen;
	--- players and projectiles never are.
	frozen: boolean

	--- The entity's persistent identity. Only entities that transactions create
	--- have one.
	read id: EntityId

	--- The original owner table index.
	read originalOwnerId: OwnerId

	--- The current owner table index.
	read ownerId: OwnerId

	--- The entity's world position in cm.
	read position: Vector3

	--- The spawned prefab that created this entity, or nil.
	read spawnedPrefab: SpawnedPrefab?

	--- The entity's world transform. Setting it teleports dynamic grids, physics
	--- entities and players; others raise an error.
	transform: Transform

	--- The entity's linear velocity in cm/s.
	velocity: Vector3

	--- False for hidden characters, physics entities and dynamic grids.
	visible: boolean

	--- Deals damage to an entity through the normal damage pipeline (Entity.Damage
	--- / Character.Damage). Returns damage applied.
	--- @param damageType Defaults to nullptr.
	--- @param instigator Defaults to nullptr.
	--- @param location Defaults to ZeroVector.
	--- @param direction Defaults to ZeroVector.
	function Damage(
		self,
		amount: number,
		damageType: DamageType?,
		instigator: Player?,
		location: Vector3?,
		direction: Vector3?
	): number

	--- Destroys a dynamic grid, physics entity, projectile, drop, or bot character
	--- immediately, bypassing trust and undo; anything else raises an error.
	function Delete(self): ()

	--- Sets one of a physics entity's or microchip grid's color slots, from zero
	--- through 15; anything else raises an error.
	function SetColor(self, slot: number, color: ByteColor): ()

	--- Converts a world-space position to this entity's local space (grid space for
	--- grids).
	function ToLocal(self, position: Vector3): Vector3

	--- Converts a world-space direction or offset vector to this entity's local
	--- space; ignores translation.
	function ToLocalVector(self, vector: Vector3): Vector3

	--- Converts a position in this entity's local space (grid space for grids) to
	--- world space.
	function ToWorld(self, position: Vector3): Vector3

	--- Converts a direction or offset vector from this entity's local space to
	--- world space; ignores translation.
	function ToWorldVector(self, vector: Vector3): Vector3
end

--- Describes an explosion: its particle and sound effects, radial damage, and
--- optional spawned projectiles.
declare extern type Explosion extends Object with
end

--- A pickable font descriptor for brick text displays.
declare extern type Font extends Asset with
end

--- An active game mode, team, or character rule.
declare extern type GameRule extends Object with
	--- The character that owns this rule, or nil for mode-wide and team rules.
	read character: Character?

	--- The rule's stable container id.
	read id: number

	--- True while this rule is live in its container on the server.
	read isActive: boolean

	--- True when this rule lives on the game mode rather than on a specific team or
	--- character.
	read isModeWide: boolean

	--- The team that owns this rule, or nil for mode-wide and character rules.
	read team: Team?

	--- The rule's type class.
	read type: GameRuleType

	--- Returns every live character this rule is in force for.
	function AffectedCharacters(self): {Character}

	--- True when this rule is in force for Character.
	function AffectsCharacter(self, character: Character): boolean

	--- True when this rule is in force for Player. Always false for a builder.
	function AffectsPlayer(self, player: Player): boolean

	--- Binds a hook subscription to this rule so it disconnects automatically when
	--- the rule is removed. Returns the subscription.
	function Own(self, subscription: Subscription): Subscription?

	--- Removes this rule from whichever container owns it (GameMode, Team, or
	--- Character).
	function Remove(self): ()
end

--- An entity that contains bricks. Positions are grid space.
declare extern type Grid extends Entity with
	--- Angular damping of a dynamic grid, clamped to >= 0. Returns 0 for static
	--- grids.
	angularDamping: number

	--- The number of bricks in the grid.
	read count: number

	--- The number of live bricks in the grid that destruction can remove, leaving
	--- out indestructible ones.
	read destructibleCount: number

	--- Linear damping of a dynamic grid, clamped to >= 0. Returns 0 for static
	--- grids.
	linearDamping: number

	--- The number of live (non-dead) bricks in the grid.
	read liveCount: number

	--- Axis-aligned local-space bounds of the grid's live bricks in grid units (10
	--- units = 1 stud).
	read localBounds: GridBounds

	--- Mass multiplier of a dynamic grid, clamped to >= 0.1. Returns 1 for static
	--- grids.
	massScale: number

	--- Whether any brick's bounds overlap the inclusive grid-space box.
	function AnyInBox(self, min: Vector3i, max: Vector3i): boolean

	--- Whether any brick's bounds touch the grid-space sphere.
	function AnyInSphere(self, center: Vector3, radius: number): boolean

	--- Returns every brick in the grid, in no particular order.
	function Bricks(self): {Brick}

	--- Returns one arbitrary brick whose bounds overlap the inclusive grid-space
	--- box, or nil.
	function FindInBox(self, min: Vector3i, max: Vector3i): Brick?

	--- Returns one arbitrary brick whose bounds touch the grid-space sphere, or
	--- nil.
	function FindInSphere(self, center: Vector3, radius: number): Brick?

	--- Returns bricks whose bounds overlap the inclusive grid-space box (maxResults
	--- 0 returns all matches).
	--- @param maxResults Defaults to 0.
	function InBox(self, min: Vector3i, max: Vector3i, maxResults: number?): {Brick}

	--- Returns bricks whose bounds touch the grid-space sphere (maxResults 0
	--- returns all matches).
	--- @param maxResults Defaults to 0.
	function InSphere(
		self,
		center: Vector3,
		radius: number,
		maxResults: number?
	): {Brick}

	--- Casts a grid-space ray against this grid's bricks. Channels filters bricks
	--- by collision channel.
	--- @param maxDistance Defaults to 100000.0.
	--- @param channels Defaults to None.
	function Raycast(
		self,
		origin: Vector3,
		direction: Vector3,
		maxDistance: number?,
		channels: BrickCollision?
	): BrickHit?

	--- Sweeps a grid-space sphere against this grid's bricks, filtered like
	--- Raycast.
	--- @param maxDistance Defaults to 100000.0.
	--- @param channels Defaults to None.
	function Sweep(
		self,
		origin: Vector3,
		direction: Vector3,
		radius: number,
		maxDistance: number?,
		channels: BrickCollision?
	): BrickHit?
end

--- Ground plate color, pattern and visibility settings.
declare extern type GroundEnvironment extends Object with
	--- Blend intensity between groundColor and groundAccentColor in [0, 1].
	variance: number

	--- Size of tiles in the ground pattern in studs, in [0.1, 64].
	varianceBrickSize: number

	--- Primary color of the ground plate.
	groundColor: Color

	--- Secondary accent color that the ground pattern blends toward.
	groundAccentColor: Color

	--- Whether the ground plate is visible.
	visible: boolean

	--- Whether the ground plate displays a stud texture.
	useStudTexture: boolean
end

--- An item held by a character.
declare extern type Item extends Entity with
	--- The item's type.
	read type: ItemType
end

--- A pickable music track descriptor.
declare extern type Music extends Audio with
end

--- A pickable one-shot brick sound descriptor wrapping a Sound asset and catalog
--- metadata.
declare extern type OneShotAudio extends Asset with
	--- Audio to use.
	read sound: Sound?
end

--- A pickable brick particle system descriptor.
declare extern type Particle extends Asset with
end

--- A physics-simulated mesh entity such as a ball or wheel.
declare extern type PhysicsEntity extends Entity with
	--- Angular damping of the physics entity, clamped to >= 0.
	angularDamping: number

	--- Buoyancy multiplier of the physics entity, clamped to >= 0.
	buoyancyScale: number

	--- The collision channel bit mask of the physics entity.
	collision: BrickCollision

	--- Whether world gravity affects the physics entity.
	enableGravity: boolean

	--- Friction preset of the physics entity.
	frictionMode: PhysicsFrictionMode

	--- Linear damping of the physics entity, clamped to >= 0.
	linearDamping: number

	--- Mass multiplier of the physics entity, clamped to >= 0.1.
	massScale: number

	--- Whether decals draw on the physics entity.
	receivesDecals: boolean

	--- Uniform scale of the physics entity, clamped to [0.01, 100].
	scale: number
end

--- A pickup placed in the world.
declare extern type Pickup extends Entity with
	--- Whether taking the pickup disables it automatically.
	read autoDisable: boolean

	--- Whether the pickup is currently enabled and can be picked up.
	enabled: boolean

	--- Seconds until the pickup automatically re-enables after being taken, or 0
	--- for manual re-enable.
	read respawnTime: number

	--- The brick that spawned this pickup, or nil if none.
	read sourceBrick: Brick?

	--- The pickup's type.
	read type: PickupType

	--- Disables the pickup and re-enables it after Timeout seconds (0 or negative
	--- stays disabled).
	--- @param timeout Defaults to 0.f.
	function Disable(self, timeout: number?): ()

	--- Consumes the pickup for Character, disabling it with its respawn timer and
	--- raising Pickup.Taken.
	function Take(self, character: Character): ()
end

--- A projectile fired by a weapon or a projectile spawner.
declare extern type Projectile extends Entity with
	--- The player who fired the projectile, or `nil` if fired by a bot or spawner.
	read instigator: Player?
end

--- A skybox layer choice for the Space map.
declare extern type SpaceTexture extends Asset with
end

--- A near or far star field cubemap.
declare extern type StarsTexture extends SpaceTexture with
end

--- A weapon held by a character.
declare extern type Weapon extends Item with
	--- Bot handling hints configured on this weapon type.
	read botConfig: WeaponBotConfig

	--- Whether this weapon instance ignores ammo/resource consumption.
	infiniteAmmo: boolean

	--- Current equip lifecycle state of the weapon (`Inactive` -> `Equipping` ->
	--- `Active` -> `Unequipping` -> `Inactive`).
	read outerState: WeaponOuterState

	--- Adds or removes Delta on the weapon's loaded count for Resource, clamped to
	--- its [min, max] range.
	function AddResource(self, resource: WeaponResource, delta: number): ()

	--- Returns the weapon's loaded count for Resource, or 0 if not declared on its
	--- state machine.
	function GetResource(self, resource: WeaponResource): number

	--- Returns the weapon's effective maximum capacity for Resource, or 0 if not
	--- declared on its state machine.
	function GetResourceMax(self, resource: WeaponResource): number

	--- Returns the weapon's minimum allowed value for Resource, or 0 if not
	--- declared on its state machine.
	function GetResourceMin(self, resource: WeaponResource): number

	--- Sets the weapon's loaded count for Resource, clamped to its [min, max]
	--- range.
	function SetResource(self, resource: WeaponResource, amount: number): ()

	--- Overrides the weapon's maximum capacity for Resource, clamped to >= its min;
	--- clamps the current count if needed.
	function SetResourceMax(self, resource: WeaponResource, newMax: number): ()
end

--- A named ammo or charge pool held by weapons and optionally by players in their
--- reserve.
declare extern type WeaponResource extends Asset with
end

--- A pickable wheel engine audio loop descriptor.
declare extern type WheelEngineAudio extends Asset with
	--- Audio to use.
	read sound: Sound?
end

--- A player's or a bot's body in the world. It is replaced on respawn.
declare extern type Character extends Entity with
	--- World-space unit aim direction.
	read aimDirection: Vector3

	--- The character's active BotAI instance, or nil for players or bots without an
	--- AI.
	read botAI: BotAI?

	--- Display name shown for a bot character, or empty for players.
	botName: string

	--- Whether the character is crouching.
	read crouched: boolean

	--- Whether the character has died.
	read dead: boolean

	--- The display name of the character's player; empty for a bot.
	read displayName: string

	--- Zero-based main inventory slot currently equipped, or -1 when none is
	--- active.
	read equippedSlot: InventorySlot

	--- World-space eye position along the character's up axis.
	read eyePosition: Vector3

	--- How much more damage the character survives.
	read health: number

	--- The item or tool currently held by the character, or nil.
	read heldItem: Item?

	--- Whether other characters can click this character to interact with it.
	interactable: boolean

	--- Whether this character is a bot rather than a player.
	read isBot: boolean

	--- Whether the character is flying.
	read isFlying: boolean

	--- Whether the character is moving on the ground.
	read isGrounded: boolean

	--- Whether the character is swimming.
	read isSwimming: boolean

	--- The character's health when undamaged.
	maxHealth: number

	--- Whether this character shows a nearby interaction prompt in third person.
	nearbyInteractable: boolean

	--- The player controlling the character, or nil for a bot.
	read player: Player?

	--- Uniform scale of the character, clamped to [0.1, 20].
	scale: number

	--- Whether a bot character displays its nametag overhead.
	showBotNametag: boolean

	--- The character's current team (player's team or bot's assigned team), or nil.
	read team: Team?

	--- The account user name of the character's player; empty for a bot.
	read userName: string

	--- World-space view rotation.
	read viewRotation: Rotator

	--- Multiplier applied to all weapon damage dealt by this character.
	weaponDamageMultiplier: number

	--- Adds or consumes Delta of a weapon resource (ammo) in the character's
	--- reserve, clamped to its [min, max] range.
	function AddResource(self, resource: WeaponResource, delta: number): ()

	--- Adds a character-addable rule of RuleType to this character and returns it,
	--- or nil if rejected. @typeparam T The game rule type.
	read AddRule: <T>(self: Character, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Removes every entry from the character's inventory.
	function ClearInventory(self): ()

	--- Returns the effective rule of `ruleType` for this character (checking
	--- Character, then Team, then GameMode), or `nil`. Always `nil` for players in
	--- builder mode. @typeparam T The game rule type.
	read EffectiveRule: <T>(self: Character, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Equips hotbar slot [0, 9], or unequips when Slot is negative.
	function EquipSlot(self, slot: InventorySlot): ()

	--- Finds the first rule of RuleType attached directly to this character, or
	--- nil. @typeparam T The game rule type.
	read FindRule: <T>(self: Character, ruleType: T & GameRuleType) -> RuleOf<T>?

	--- Returns the total finite stack count of Prefab in the character's inventory.
	function GetPrefabCount(self, prefab: Prefab): number

	--- Returns the character's reserve count for a weapon resource (ammo).
	function GetResource(self, resource: WeaponResource): number

	--- Returns the character's effective maximum reserve for Resource, or 0 if
	--- players do not carry it.
	function GetResourceMax(self, resource: WeaponResource): number

	--- Returns the character's minimum allowed reserve for Resource, or 0 if
	--- players do not carry it.
	function GetResourceMin(self, resource: WeaponResource): number

	--- Grants Count instances of ItemType to the character's inventory. Returns the
	--- item instance, or nil if none fit. @typeparam T The item type.
	--- @param count Defaults to 1.
	read GiveItem: <T>(self: Character, itemType: T & ItemType, count: number?) -> ItemOf<T>?

	--- Grants Count copies of Prefab to the character's finite inventory stacks.
	--- Returns how many fit.
	--- @param count Defaults to 1.
	function GivePrefab(self, prefab: Prefab, count: number?): number

	--- Restores up to Amount health on a living character. Returns what was
	--- actually restored.
	function Heal(self, amount: number): number

	--- Returns every item instance currently stored in the character's main
	--- inventory.
	function Items(self): {Item}

	--- Kills a living character, bypassing invulnerability and builder mode.
	--- @param instigator Defaults to nullptr.
	function Kill(self, instigator: Player?): ()

	--- Adds velocity in cm/s to the character. Upward velocity lifts them off the
	--- ground.
	function Launch(self, velocity: Vector3): ()

	--- Removes up to Count items of ItemType from the character's inventory.
	--- Returns how many were removed.
	--- @param count Defaults to 1.
	function RemoveItem(self, itemType: ItemType, count: number?): number

	--- Removes up to Count copies of Prefab from the character's finite inventory
	--- stacks. Returns how many were removed.
	--- @param count Defaults to 1.
	function RemovePrefab(self, prefab: Prefab, count: number?): number

	--- Removes a rule from this character.
	function RemoveRule(self, rule: GameRule): ()

	--- Returns every rule attached directly to this character.
	function Rules(self): {GameRule}

	--- Replaces a bot character's active BotAI with AiType, or clears it when nil.
	--- Returns the new BotAI, or nil.
	--- @param aiType Defaults to nullptr.
	function SetBotAI(self, aiType: BotAIType?): BotAI?

	--- Sets the character's reserve count for a weapon resource (ammo), clamped to
	--- its [min, max] range.
	function SetResource(self, resource: WeaponResource, amount: number): ()

	--- Overrides the character's maximum reserve for Resource, clamped to >= its
	--- min; clamps the current count if needed.
	function SetResourceMax(self, resource: WeaponResource, newMax: number): ()

	--- Assigns a bot character to Team, or the unaffiliated team when nil. Ignored
	--- for players and the builder team.
	--- @param team Defaults to nullptr.
	function SetTeam(self, team: Team?): ()
end

--- Something a player dropped in the world, for anyone to pick up.
declare extern type Drop extends Entity with
	--- The brick type of a brick stack, else nil.
	read brickType: BrickType?

	--- Stack size, or amount of a weapon resource. Always 1 when `infinite` is
	--- true. Check `infinite` to test for an infinite stack.
	read count: number

	--- The player who dropped it, else nil.
	read dropper: Player?

	--- The entity type of an entity stack, else nil.
	read entityType: EntityType?

	--- Whether taking it gives an infinite stack.
	read infinite: boolean

	--- The item type of a dropped item, else nil.
	read itemType: ItemType?

	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string

	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?
end

--- A nebula skybox: color and alpha cubemaps.
declare extern type NebulaTexture extends SpaceTexture with
end

--- An ambient background sound choice.
declare extern type AmbienceType extends Asset with
end

--- A bot AI type defined by Content.BotAI. Subscribe to Attached, Detached, Think,
--- MoveFinished, and Interacted hooks.
declare extern type BotAIType extends Asset with
	read __botai: BotAI

	--- Raised when a BotAI attaches to a bot character (also replayed on script
	--- load/reload).
	read Attached: Notification<BotAIAttachedEvent>

	--- Raised when a BotAI detaches because the bot died, despawned, or switched AI
	--- types.
	read Detached: Notification<BotAIDetachedEvent>

	--- Raised when a character interacts with a bot running this AI.
	read Interacted: Notification<BotAIInteractedEvent>

	--- Raised when a bot's MoveTo, MoveToCharacter, or MoveToRandom finishes.
	read MoveFinished: Notification<BotAIMoveFinishedEvent>

	--- Periodic staggered AI think step. Derived AIs may Intercept and Cancel to
	--- replace base logic.
	read Think: Operation<BotAIThinkGuard, BotAIThinkIntercept, BotAIThinkEvent>
end

--- A chat command defined by Content.ChatCommand. Subscribe to its Called hook to
--- handle invocations.
declare extern type ChatCommandType extends Asset with
	read __chatcommand: ChatCommand

	--- A custom Content.ChatCommand was invoked with valid arguments and
	--- permissions.
	read Called: FilteredNotification<ChatCommandCalledEvent, ChatCommandCalledFilter>
end

--- Describes a form of damage, its kill-feed icon, and its physical impulse.
declare extern type DamageType extends Asset with
end

--- An entity type naming what to spawn.
declare extern type EntityType extends Asset with
end

--- An explosion's effects, radial damage and sub-projectiles.
declare extern type ExplosionType extends Asset with
	read __explosion: Explosion

	--- An explosion is about to detonate on the server.
	read Detonate: Operation<ExplosionDetonateGuard, ExplosionDetonateIntercept, ExplosionDetonateEvent>
end

--- A game rule type from Content.GameRule, Content.TeamRule, or a built-in rule.
declare extern type GameRuleType extends Asset with
	read __rule: GameRule

	--- A game rule was added to the game mode, a team, or a character.
	read Added: Notification<GameRuleAddedEvent>

	--- A game rule was removed from the game mode, a team, or a character.
	read Removed: Notification<GameRuleRemovedEvent>
end

--- An item type a player can hold.
declare extern type ItemType extends Asset with
	read __item: Item

	--- A character put away an item.
	read Unwielded: Notification<ItemUnwieldedEvent>

	--- A character wielded an item.
	read Wielded: Notification<ItemWieldedEvent>

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>
end

--- A weapon type a player can wield.
declare extern type WeaponType extends ItemType with
	read __item: Weapon

	--- A weapon fired a shot or started a melee swing on the server.
	read Fired: Notification<WeaponFiredEvent>

	--- A weapon hit is about to apply damage on the server.
	read Hit: FilteredOperation<WeaponHitGuard, WeaponHitIntercept, WeaponHitEvent, WeaponHitFilter>

	--- A weapon entered a state containing a TriggerEvent behavior defined on its
	--- WeaponStateMachine.
	read Triggered: FilteredNotification<WeaponTriggeredEvent, WeaponTriggeredFilter>
end

--- A pickup type naming what an item spawn places.
declare extern type PickupType extends Asset with
	read __pickup: Pickup

	--- A character collected a pickup, either by touching it or via
	--- `pickup:Take(character)`.
	read Taken: Notification<PickupTakenEvent>

	--- A character touched an enabled pickup. Cancelling prevents the pickup from
	--- being collected and skips `Observe` handlers.
	read Touch: Operation<PickupTouchGuard, PickupTouchIntercept, PickupTouchEvent>

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>
end

--- What a weapon or spawner fires.
declare extern type ProjectileType extends Asset with
	read __projectile: Projectile

	--- A projectile bounced off a surface on the server.
	read Bounced: FilteredNotification<ProjectileBouncedEvent, ProjectileBouncedFilter>

	--- A server-simulated projectile is about to apply direct hit damage.
	--- Player-fired weapon hits arrive in Weapon.Hit instead.
	read Hit: FilteredOperation<ProjectileHitGuard, ProjectileHitIntercept, ProjectileHitEvent, ProjectileHitFilter>

	--- A projectile spawned on the server.
	read Spawned: FilteredNotification<ProjectileSpawnedEvent, ProjectileSpawnedFilter>

	--- A projectile stopped (impacted or exploded on direct hit) on the server.
	read Stopped: FilteredNotification<ProjectileStoppedEvent, ProjectileStoppedFilter>

	--- A projectile expired at the end of its lifetime on the server.
	read TimedOut: FilteredNotification<ProjectileTimedOutEvent, ProjectileTimedOutFilter>

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>
end

--- A weak reference to a brick that becomes invalid when the brick is removed.
declare extern type Brick with
	--- Whether the brick still exists.
	read alive: boolean

	--- The brick's asset.
	read asset: BrickAsset

	--- The collision channel bit mask.
	collision: BrickCollision

	--- The brick color with fully opaque alpha.
	color: ByteColor

	--- Every component attached to the brick.
	read components: {Component}

	--- Whether this brick has been destroyed in place.
	read dead: boolean

	--- The grid containing the brick.
	read grid: Grid

	--- The brick's persistent identity. Stays meaningful after removal and across
	--- undo.
	read id: BrickId

	--- Whether destruction ignores this brick.
	indestructible: boolean

	--- The entity this joint brick holds, or nil when the brick is not a connected
	--- joint.
	read jointTarget: Entity?

	--- World transform the joint attaches its target at, or nil when the brick is
	--- not a joint.
	read jointTransform: Transform?

	--- The brick material.
	material: BrickMaterial

	--- The compressed material alpha from zero through ten.
	materialAlpha: number

	--- The brick's axis-aligned orientation.
	read orientation: Orientation

	--- The original owner table index.
	originalOwnerId: OwnerId

	--- The current owner table index.
	ownerId: OwnerId

	--- The brick position in grid units (10 = 1 stud, 4 = 1 plate).
	read position: Vector3i

	--- The brick's sized type.
	read type: BrickType

	--- Whether the brick is rendered.
	visible: boolean

	--- Connects this joint brick to target immediately, bypassing trust and undo.
	--- attach is the target's transform relative to jointTransform. False when the
	--- brick is not a free joint or the joint refuses the target.
	function ConnectJoint(self, target: Entity, attach: Transform): boolean

	--- Deletes the brick immediately, bypassing trust and undo.
	function Delete(self): ()

	--- Disconnects this joint brick immediately, bypassing trust and undo. False
	--- when it was not connected.
	function DisconnectJoint(self): boolean

	--- Moves the brick to a new grid position. Returns false when blocked by
	--- overlap or capacity.
	function TryMove(self, newPosition: Vector3i): boolean

	--- Moves and reorients the brick in one step. Nothing changes when the move is
	--- blocked.
	function TryMoveAndReorient(
		self,
		newPosition: Vector3i,
		newOrientation: Orientation
	): boolean

	--- Reorients the brick in place. Returns false when the new orientation would
	--- overlap.
	function TryReorient(self, newOrientation: Orientation): boolean

	--- Resizes a procedural brick to a new HALF size and position. Returns false
	--- when blocked or not resizable.
	function TryResize(self, newSize: Vector3i, newPosition: Vector3i): boolean
end

--- A grid-local trace hit; position and normal are in grid space.
declare extern type BrickHit with
	--- The brick that was hit.
	read brick: Brick?

	--- The grid-space hit position.
	read position: Vector3

	--- The grid-space hit normal.
	read normal: Vector3

	--- The hit distance in grid units.
	read distance: number
end

--- A persistent brick identity. Stays meaningful after removal and resolves again
--- when undo restores the brick.
declare extern type BrickId with
	--- Whether the persistent id currently resolves to a live brick.
	read alive: boolean

	--- The live brick for this id, or nil while it does not exist.
	read brick: Brick?
end

--- One entry in the world's brick owner table.
declare extern type BrickOwner with
	--- The owner table index. Index 0 is the reserved PUBLIC owner.
	read ownerId: OwnerId

	--- The owner's account id, or empty for the PUBLIC owner.
	read userId: UserId

	--- The owner's account user name.
	read userName: string

	--- The owner's display name.
	read displayName: string
end

--- A reusable brick placement template for Place and Transaction.Place. Invalid
--- property assignments are ignored.
declare extern type Builder with
	--- The brick asset to place. Assigning an asset resets size to the asset's
	--- default.
	asset: BrickAsset?

	--- The collision channel bit mask. Bits outside the valid channels are ignored.
	collision: BrickCollision

	--- The brick color. The alpha channel is replaced by materialAlpha when
	--- placing.
	color: ByteColor

	--- The target grid. Defaults to the global grid while unset.
	grid: Grid?

	--- Whether destruction ignores placed bricks.
	indestructible: boolean

	--- The brick material. Defaults to Plastic.
	material: BrickMaterial

	--- The compressed material alpha from zero through ten. Out-of-range values are
	--- ignored.
	materialAlpha: number

	--- The owner table index. Defaults to zero, the reserved PUBLIC owner.
	--- Out-of-range values are ignored.
	ownerId: OwnerId

	--- HALF size for resizable assets; nil while unset, zero clears. Sizes the
	--- asset cannot take are ignored.
	size: Vector3i?

	--- The brick type resolved from the asset and size, or nil while no asset is
	--- set.
	read type: BrickType?

	--- Whether placed bricks are rendered.
	visible: boolean

	--- Places a brick immediately, bypassing trust and undo. Returns nil when
	--- blocked or unconfigured.
	function Place(self, position: Vector3i, orientation: Orientation): Brick?
end

declare extern type BuilderConstructor with
	--- Creates a new Builder.
	function __call(self): Builder

	--- Creates a builder configured like an existing brick: asset, size,
	--- appearance, collision, grid, and owner.
	read From: (brick: Brick) -> Builder
end

--- Creates a new Builder.
declare Builder: BuilderConstructor

--- Style and placement options for player:DisplayText.
declare extern type DisplayText with
	--- Screen anchor as a fraction (0 = left/top, 1 = right/bottom).
	anchor: Vector2

	--- Offset from anchor in DPI-scaled screen pixels (positive X = right, positive
	--- Y = down).
	position: Vector2

	--- Widget pivot in [0, 1].
	pivot: Vector2

	--- Font size in points, clamped to [1, 256].
	fontSize: number

	--- Base text color.
	color: ByteColor

	--- Outline thickness in pixels, clamped to [0, 16].
	outlineSize: number

	--- Outline color.
	outlineColor: ByteColor

	--- Seconds on screen; 0 stays until replaced or removed.
	lifetime: number

	--- Seconds to interpolate visual changes from the previous state; 0 is instant.
	transition: number

	--- Draw order among display texts; higher draws on top.
	zOrder: number

	--- Render scale multiplier.
	scale: Vector2

	--- Rotation angle in degrees.
	angle: number

	--- Width in DPI-scaled screen pixels before wrapping; 0 disables wrapping.
	wrapWidth: number

	--- Horizontal text justification.
	justification: DisplayTextJustification

	--- Transition easing curve.
	easing: DisplayTextEasing

	--- Draw a background box behind the text.
	background: boolean

	--- Background fill color when background is enabled.
	backgroundColor: ByteColor

	--- Extra padding around the text in DPI-scaled screen pixels when background is
	--- enabled.
	backgroundPadding: Vector2

	--- Corner radius of the background box in DPI-scaled screen pixels.
	backgroundCornerRadius: number
end

--- Creates a DisplayText. Omitted arguments use the type's defaults.
declare DisplayText: (
	anchor: Vector2?,
	position: Vector2?,
	pivot: Vector2?,
	fontSize: number?,
	color: ByteColor?,
	outlineSize: number?,
	outlineColor: ByteColor?,
	lifetime: number?,
	transition: number?,
	zOrder: number?,
	scale: Vector2?,
	angle: number?,
	wrapWidth: number?,
	justification: DisplayTextJustification?,
	easing: DisplayTextEasing?,
	background: boolean?,
	backgroundColor: ByteColor?,
	backgroundPadding: Vector2?,
	backgroundCornerRadius: number?
) -> DisplayText

--- A persistent entity identity. It resolves again when undo restores the entity.
declare extern type EntityId with
	--- Whether the persistent id currently resolves to a live entity.
	read alive: boolean

	--- The live entity for this id, or nil while it does not exist.
	read entity: Entity?
end

--- Axis-aligned local-space bounding box of a grid's live bricks (in grid units; 10
--- units = 1 stud).
declare extern type GridBounds with
	--- Center of the local bounds in grid units.
	read center: Vector3

	--- Half-size extent of the local bounds in grid units.
	read extent: Vector3

	--- Minimum corner (center - extent) in grid units.
	read min: Vector3

	--- Maximum corner (center + extent) in grid units.
	read max: Vector3

	--- Full size (extent * 2) in grid units.
	read size: Vector3
end

--- Optional settings for bot navigation requests.
declare extern type NavMoveOptions with
	--- Arrival radius in cm; values at or below zero use the default for the bot's
	--- scale.
	acceptanceRadius: number

	--- Whether the bot may jump along the path.
	canJump: boolean

	--- Maximum number of jumps allowed on the path; negative means unlimited.
	maxJumps: number

	--- Maximum seconds to spend on this move before cancelling; values at or below
	--- zero disable timeout.
	timeout: number
end

--- Creates a NavMoveOptions. Omitted arguments use the type's defaults.
declare NavMoveOptions: (
	acceptanceRadius: number?,
	canJump: boolean?,
	maxJumps: number?,
	timeout: number?
) -> NavMoveOptions

--- Pollable handle for an async Nav.RequestPath query.
declare extern type NavQuery with
	--- Resolved world-space goal position once ready.
	read goal: Vector3

	--- True once the async path query has completed or been cancelled.
	read ready: boolean

	--- Current status of the query (Pending while running, then Complete, Partial,
	--- or Unreachable).
	read status: NavPathStatus

	--- World-space waypoints along the solved path, empty until ready or when
	--- unreachable.
	read waypoints: {NavWaypoint}

	--- Cancels the pending query if it has not completed yet.
	function Cancel(self): ()
end

--- Options for standalone Nav.RequestPath queries.
declare extern type NavQueryOptions with
	--- Whether paths may include jumps.
	canJump: boolean

	--- Maximum jumps allowed on the path; negative means unlimited.
	maxJumps: number

	--- Character collision channel index (0 through 3) used to evaluate team-gated
	--- brick collision during pathfinding.
	teamChannel: number
end

--- Creates a NavQueryOptions. Omitted arguments use the type's defaults.
declare NavQueryOptions: (
	canJump: boolean?,
	maxJumps: number?,
	teamChannel: number?
) -> NavQueryOptions

--- One world-space waypoint along a navigation path.
declare extern type NavWaypoint with
	--- World-space feet position of this waypoint.
	read position: Vector3

	--- How the bot transitions into this waypoint.
	read edgeType: NavEdgeType
end

--- One object touching a world-space overlap volume.
declare extern type OverlapHit with
	--- The touching entity, if any.
	read entity: Entity?

	--- The touching grid, if the object was a brick grid.
	read grid: Grid?
end

--- A prefab placed into a brick grid by Prefab:Place.
declare extern type PlacedPrefab with
	--- Every live brick placed by this call.
	read bricks: {Brick}

	--- Number of bricks skipped because another brick occupied the space.
	read bricksBlocked: number

	--- Every live entity placed by this call.
	read entities: {Entity}

	--- The grid the prefab was placed into, or nil if it was destroyed.
	read grid: Grid?

	--- Destroys every live brick and entity in this placed prefab immediately,
	--- bypassing trust and undo.
	function Delete(self): ()
end

--- A wire port constant from a component type object.
declare extern type PortRef with
	--- Whether the port is an output.
	read isOutput: boolean

	--- The key of the type object's constant for this port, such as "output"; the
	--- raw port name for one without a constant.
	read name: string
end

--- A reference to a prefab: either a content ID ("base:prefabs/...",
--- "my_mod:machines/drill") or a world-bundle upload path
--- ("Prefabs/Uploads/<hash>.brz").
declare extern type Prefab with
	--- Number of bricks in the prefab, or 0 if unresolved.
	read brickCount: number

	--- Number of entities in the prefab, or 0 if unresolved.
	read entityCount: number

	--- Canonical content ID ("base:prefabs/...", "my_mod:...") or world upload path
	--- ("Prefabs/Uploads/<hash>.brz").
	read id: PrefabId

	--- Display name stored in the prefab's bundle metadata, or empty if unset.
	read name: string

	--- Whether this prefab currently resolves in the active content packages or
	--- loaded world.
	read valid: boolean

	--- Places the prefab into Grid (defaults to the global grid) at Position,
	--- bypassing trust, limits, and undo. Returns nil if placement fails.
	--- @param orientation Defaults to Z_Positive_0.
	--- @param grid Defaults to nullptr.
	--- @param ownerId Defaults to 0.
	function Place(
		self,
		position: Vector3i,
		orientation: Orientation?,
		grid: Grid?,
		ownerId: OwnerId?
	): PlacedPrefab?

	--- Spawns the prefab into a new dynamic grid at Transform, bypassing trust,
	--- limits, and undo. Velocity is world-space cm/s for unfrozen physics objects.
	--- Lifetime destroys spawned actors after that many seconds, or never when 0 or
	--- less. Returns nil if spawning fails.
	--- @param velocity Defaults to ZeroVector.
	--- @param lifetime Defaults to 0.0.
	--- @param ownerId Defaults to 0.
	function Spawn(
		self,
		transform: Transform,
		velocity: Vector3?,
		lifetime: number?,
		ownerId: OwnerId?
	): SpawnedPrefab?
end

--- A prefab instance spawned into a dynamic grid by Prefab:Spawn or a prefab
--- spawner.
declare extern type SpawnedPrefab with
	--- Whether any entity in this spawned prefab is still alive.
	read alive: boolean

	--- Every live entity in this spawned prefab and any prefabs spawned from it.
	read entities: {Entity}

	--- The spawned dynamic grid, or nil if the prefab had no bricks or it was
	--- destroyed.
	read grid: Grid?

	--- The primary entity: the dynamic grid if present, else the first spawned
	--- entity, or nil.
	read primaryEntity: Entity?

	--- Destroys every entity in this spawned prefab and any prefabs spawned from it
	--- immediately, bypassing trust and undo.
	function Delete(self): ()
end

--- A live hook subscription. Falsy once disconnected.
declare extern type Subscription with
	--- True while this hook subscription is still active.
	read alive: boolean

	--- Unsubscribes this hook subscription.
	function Disconnect(self): ()
end

--- Reusable terrain sculpting, styling, and painting configuration for Apply and
--- Transaction.ApplyTerrain. Invalid assignments are ignored.
declare extern type TerrainEditor with
	--- World-space drag direction for Pinch and Magnify. Defaults to
	--- Vector3.forward.
	direction: Vector3

	--- The sculpting, styling, or painting mode. Defaults to Dig.
	mode: TerrainEditorMode

	--- World-space unit brush up axis for directional modes. Defaults to
	--- Vector3.up.
	normal: Vector3

	--- Color used in Paint mode (mapped to the nearest server palette color).
	--- Defaults to white.
	paintColor: ByteColor

	--- Inward pinch share for Crease and Ridge, clamped to [0, 0.9]. Defaults to
	--- 0.5.
	pinch: number

	--- Brush radius in centimeters, clamped to [32, 4096]. Defaults to 500.
	radius: number

	--- Noise seed for Roughen and Crack. Defaults to 0.
	seed: number

	--- Normalized brush strength in [0, 1]. Defaults to 1.
	strength: number

	--- Shape style applied in Shape mode, or merged over defaults on sculpt modes.
	style: TerrainStyle

	--- Style fields reset to biome natural before applying style; None defaults to
	--- AllShape in ResetShape mode.
	styleReset: TerrainStyleField

	--- Whether Shape, ResetShape, and Paint only affect samples near the terrain
	--- surface. Defaults to false.
	surfaceOnly: boolean

	--- World-space reference point on Flatten's plane; nil flattens to the stroke
	--- center. Use ClearTarget to unset.
	target: Vector3?

	--- Explicit target terrain, or nil to auto-resolve the terrain containing each
	--- stroke's center.
	terrain: Terrain?

	--- Whether sculpt modes apply the drill tool's default style tweaks before
	--- merging style. Defaults to true.
	useDefaultStyle: boolean

	--- Applies the configured stroke immediately, bypassing undo. Returns false if
	--- invalid or no terrain was hit.
	--- @param normal Defaults to ZeroVector.
	--- @param terrain Defaults to nullptr.
	function Apply(
		self,
		center: Vector3,
		normal: Vector3?,
		terrain: Terrain?
	): boolean

	--- Clears target so Flatten uses each stroke's center.
	function ClearTarget(self): ()
end

--- Creates a new TerrainEditor.
declare TerrainEditor: () -> TerrainEditor

--- Reusable terrain brick-shape style override for TerrainEditor. Unset fields read
--- as nil; use Clear or ClearAll to unset.
declare extern type TerrainStyle with
	--- Whole-block quantization width, or nil while unset. Use Clear to unset.
	blockSize: TerrainWidth?

	--- Horizontal bump width, or nil while unset. Use Clear to unset.
	bumpWidth: TerrainWidth?

	--- Roughness bumpiness in plates (0..7), or nil while unset. Use Clear to
	--- unset.
	bumpiness: number?

	--- Bit mask of fields currently set on this style.
	read fields: TerrainStyleField

	--- Whether flowers grow on studs, or nil while unset. Use Clear to unset.
	flowers: boolean?

	--- Downward brick plate offset, or nil while unset. Use Clear to unset.
	plateOffset: TerrainPlateOffset?

	--- Whether slopes use ramps rather than square steps, or nil while unset. Use
	--- Clear to unset.
	ramps: boolean?

	--- Whether bumps only rise in scattered columns, or nil while unset. Use Clear
	--- to unset.
	scattered: boolean?

	--- Vertical slope step height, or nil while unset. Use Clear to unset.
	stepHeight: TerrainStepHeight?

	--- Whether top bricks are smooth tiles, or nil while unset. Use Clear to unset.
	tiles: boolean?

	--- Clears the specified fields back to unset.
	function Clear(self, fields: TerrainStyleField): ()

	--- Clears every field back to unset.
	function ClearAll(self): ()
end

declare extern type TerrainStyleConstructor with
	--- Creates a new TerrainStyle.
	function __call(self): TerrainStyle

	--- Returns the drill's Boulders shape preset (wide bumps and 4-stud blocks).
	read Boulders: () -> TerrainStyle

	--- Returns the drill's Meadow shape preset (gentle bumps with flowers).
	read Meadow: () -> TerrainStyle

	--- Returns the drill's Path shape preset (smooth tiles sunk by 1 plate).
	read Path: () -> TerrainStyle

	--- Returns the drill's Paved shape preset (square steps with smooth tiles).
	read Paved: () -> TerrainStyle

	--- Returns the drill's Rubble shape preset (maximum bumpiness).
	read Rubble: () -> TerrainStyle

	--- Returns the drill's Smooth shape preset (smooth tiles).
	read Smooth: () -> TerrainStyle

	--- Returns the drill's Spires shape preset (scattered tall bumps).
	read Spires: () -> TerrainStyle

	--- Returns the drill's Terraces shape preset (6-plate square steps).
	read Terraces: () -> TerrainStyle
end

--- Creates a new TerrainStyle.
declare TerrainStyle: TerrainStyleConstructor

--- A world-space trace hit.
declare extern type TraceHit with
	--- The entity that was hit, if any. Grid hits give the grid entity.
	read entity: Entity?

	--- The brick that was hit, if any.
	read brick: Brick?

	--- The terrain that was hit, if any.
	read terrain: Terrain?

	--- The world-space hit position.
	read position: Vector3

	--- The world-space hit normal.
	read normal: Vector3

	--- The hit distance.
	read distance: number
end

--- Brick and entity actions applied once as a player by Execute.
declare extern type Transaction with
	--- Merge tag for combining consecutive commits into one undo step. Prefixed
	--- with Lua. at execution.
	mergeTag: string

	--- Description shown for the transaction's undo history entry.
	description: string

	--- Records applying a terrain editor stroke at Center. Normal overrides the
	--- editor's normal when non-zero; Terrain overrides its target terrain.
	--- @param normal Defaults to ZeroVector.
	--- @param terrain Defaults to nullptr.
	function ApplyTerrain(
		self,
		editor: TerrainEditor,
		center: Vector3,
		normal: Vector3?,
		terrain: Terrain?
	): boolean

	--- Records attaching a component type to a brick.
	function Attach(self, id: BrickId, type: ComponentType): ()

	--- Records attaching a rail follower brick to the nearest rail in reach, or
	--- releasing it.
	function AttachRailFollower(self, id: BrickId, attached: boolean): ()

	--- Records connecting an output port of one brick's component to an input port
	--- of another's.
	function Connect(self, sourceId: BrickId, output: OutputPort<Component>, targetId: BrickId, input: InputPort<Component>): ()

	--- Records connecting a joint brick to an entity; attach is the entity's
	--- transform relative to the joint's jointTransform.
	function ConnectJoint(
		self,
		jointId: BrickId,
		entityId: EntityId,
		attach: Transform
	): ()

	--- Records deleting a brick.
	function Delete(self, id: BrickId): ()

	--- Records deleting an entity.
	function DeleteEntity(self, id: EntityId): ()

	--- Records detaching a component type from a brick.
	function Detach(self, id: BrickId, type: ComponentType): ()

	--- Records removing a wire between two ports.
	function Disconnect(self, sourceId: BrickId, output: OutputPort<Component>, targetId: BrickId, input: InputPort<Component>): ()

	--- Records disconnecting a joint brick from the entity it holds.
	function DisconnectJoint(self, jointId: BrickId, entityId: EntityId): ()

	--- Executes the recorded actions now as player. Runs once; repeat calls return
	--- an empty report.
	function Execute(self, player: Player): TransactionReport

	--- Records moving a brick with an optional new orientation; omitting it keeps
	--- the current one.
	function Move(
		self,
		id: BrickId,
		newPosition: Vector3i,
		newOrientation: Orientation?
	): ()

	--- Records teleporting an entity to a new transform.
	function MoveEntity(self, id: EntityId, newTransform: Transform): ()

	--- Records placing a new brick from a builder's configuration and returns the
	--- reserved id, invalid when nothing was recorded. gridId overrides the
	--- builder's grid.
	function Place(
		self,
		builder: Builder,
		position: Vector3i,
		orientation: Orientation,
		gridId: EntityId?
	): BrickId

	--- Records placing an entity; a dynamic-grid entity type creates a new dynamic
	--- grid. Returns the reserved id.
	--- @param frozen Defaults to false.
	--- @param ownerId Defaults to 0.
	function PlaceEntity(
		self,
		type: EntityType,
		transform: Transform,
		frozen: boolean?,
		ownerId: OwnerId?,
		colors: {ByteColor}?
	): EntityId

	--- Records placing a prefab onto GridId (defaulting to the global grid).
	--- Returns false if the prefab could not be resolved.
	--- @param orientation Defaults to Z_Positive_0.
	--- @param takeFromInventory Defaults to false.
	--- @param preserveOwnership Defaults to false.
	function PlacePrefab(
		self,
		prefab: Prefab,
		position: Vector3i,
		orientation: Orientation?,
		gridId: EntityId?,
		takeFromInventory: boolean?,
		preserveOwnership: boolean?
	): boolean

	--- Records reorienting a brick in place.
	function Reorient(self, id: BrickId, newOrientation: Orientation): ()

	--- Records resizing a resizable brick to a new HALF size and position in one
	--- step.
	function Resize(self, id: BrickId, newSize: Vector3i, newPosition: Vector3i): ()

	--- Records placing a brick under an EXISTING id so wire and joint references
	--- re-link. Skips if the id is live.
	function Restore(
		self,
		id: BrickId,
		builder: Builder,
		position: Vector3i,
		orientation: Orientation,
		gridId: EntityId?
	): ()

	--- Records setting a component input from a port constant. Base-class ports are
	--- skipped unless the brick holds a matching component.
	function Set(self, id: BrickId, port: InputPort<Component>, value: WireValue): ()

	--- Records setting a brick's collision channels.
	function SetCollision(self, id: BrickId, newChannels: BrickCollision): ()

	--- Records setting a brick's color.
	function SetColor(self, id: BrickId, newColor: ByteColor): ()

	--- Records setting a brick's color and material in one action.
	function SetColorAndMaterial(
		self,
		id: BrickId,
		newColor: ByteColor,
		newMaterial: BrickMaterial,
		newMaterialAlpha: number
	): ()

	--- Records setting one of an entity's color slots, from zero through 15.
	function SetEntityColor(
		self,
		id: EntityId,
		slot: number,
		newColor: ByteColor
	): ()

	--- Records freezing or unfreezing physics simulation on an entity.
	function SetFrozen(self, id: EntityId, frozen: boolean): ()

	--- Records marking a brick indestructible or clearing the mark.
	function SetIndestructible(self, id: BrickId, newIndestructible: boolean): ()

	--- Records setting a brick's material and material alpha.
	function SetMaterial(
		self,
		id: BrickId,
		newMaterial: BrickMaterial,
		newMaterialAlpha: number
	): ()

	--- Records changing a brick's owner.
	function SetOwner(self, id: BrickId, newOwner: Player): ()

	--- Records showing or hiding a brick.
	function SetVisibility(self, id: BrickId, newVisible: boolean): ()
end

--- Creates a Transaction. Omitted arguments use the type's defaults.
declare Transaction: (mergeTag: string?, description: string?) -> Transaction

--- What a commit accomplished.
declare extern type TransactionReport with
	--- Number of bricks placed.
	read bricksPlaced: number

	--- Number of bricks deleted.
	read bricksDeleted: number

	--- Number of bricks changed.
	read bricksChanged: number

	--- Number of bricks that could not be placed because they were blocked.
	read bricksBlocked: number

	--- Number of bricks that already had the desired state.
	read bricksSkipped: number

	--- Number of bricks skipped due to missing trust.
	read bricksUntrusted: number

	--- Number of bricks that no longer existed (for example, removed by another
	--- player).
	read bricksNotFound: number

	--- Number of bricks that could not be placed because their template was
	--- invalid.
	read bricksInvalid: number

	--- Number of entities placed.
	read entitiesPlaced: number

	--- Number of entities deleted.
	read entitiesDeleted: number

	--- Number of entities changed.
	read entitiesChanged: number

	--- Number of entities that could not be placed because they were blocked.
	read entitiesBlocked: number

	--- Number of entities that already had the desired state.
	read entitiesSkipped: number

	--- Number of entities skipped due to missing trust.
	read entitiesUntrusted: number

	--- Number of entities that no longer existed.
	read entitiesNotFound: number

	--- Number of entities that could not be placed because their template was
	--- invalid.
	read entitiesInvalid: number

	--- Number of entities that could not be placed because they would exceed the
	--- player's quota.
	read entitiesOverQuota: number

	--- Extra feedback lines reported by some actions.
	read messages: {string}
end

--- Read-only bot usage hints defined on a weapon type.
declare extern type WeaponBotConfig with
	--- How bots use this weapon (Rifle, SingleShot, Sword, Throwable).
	read weaponClass: WeaponClass

	--- Minimum attack range in cm, or negative when disabled.
	read minAttackRange: number

	--- Maximum attack range in cm, or negative when disabled.
	read maxAttackRange: number

	--- Seconds after firing before a bot requests a reload.
	read reloadTimer: number

	--- Minimum seconds to hold primary fire for charge weapons, or negative when
	--- disabled.
	read minChargeTime: number
end

--- One wire hop; a rerouter is an ordinary component at either end.
declare extern type Wire with
	--- The component the wire leaves.
	read source: Component?

	--- The source's output port, equal to its type's port constant.
	read output: OutputPort<Component>

	--- The component the wire enters.
	read target: Component?

	--- The target's input port, equal to its type's port constant.
	read input: InputPort<Component>
end

--- Raised when a BotAI attaches to a bot character (also replayed on script
--- load/reload).
export type BotAIAttachedEvent<T = BotAI> = {
	--- The newly active BotAI instance.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character controlled by this AI.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
}

--- Filter table passed to BotAI.Attached:Where.
export type BotAIAttachedFilter = {
	aiType: (string | BotAIType)?,
}

--- Raised when a BotAI detaches because the bot died, despawned, or switched AI
--- types.
export type BotAIDetachedEvent<T = BotAI> = {
	--- The BotAI instance being detached.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character, or nil if already destroyed.
	read character: Character?,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
}

--- Filter table passed to BotAI.Detached:Where.
export type BotAIDetachedFilter = {
	aiType: (string | BotAIType)?,
}

--- Raised when a character interacts with a bot running this AI.
export type BotAIInteractedEvent<T = BotAI> = {
	--- The BotAI instance whose bot was interacted with.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character that was interacted with.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
	--- The character that interacted with this bot.
	read interactor: Character,
	--- The player controlling the interacting character, or nil when another bot
	--- interacted.
	read player: Player?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
}

--- Filter table passed to BotAI.Interacted:Where.
export type BotAIInteractedFilter = {
	aiType: (string | BotAIType)?,
}

--- Raised when a bot's MoveTo, MoveToCharacter, or MoveToRandom finishes.
export type BotAIMoveFinishedEvent<T = BotAI> = {
	--- The BotAI instance whose move finished.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
	--- Outcome of the movement request.
	read status: NavMoveStatus,
	--- Monotonic move id returned by the MoveTo call that ended.
	read moveId: MoveId,
}

--- Filter table passed to BotAI.MoveFinished:Where.
export type BotAIMoveFinishedFilter = {
	aiType: (string | BotAIType)?,
}

--- Periodic staggered AI think step. Derived AIs may Intercept and Cancel to
--- replace base logic.
export type BotAIThinkEvent<T = BotAI> = {
	--- The BotAI instance thinking.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
	--- Seconds elapsed since this bot's previous Think step.
	read deltaTime: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to BotAI.Think:Where.
export type BotAIThinkFilter = {
	aiType: (string | BotAIType)?,
}

--- BotAI.Think as an Intercept handler receives it. It is valid only while the handler runs.
export type BotAIThinkIntercept<T = BotAI> = {
	--- The BotAI instance thinking.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
	--- Seconds elapsed since this bot's previous Think step.
	read deltaTime: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: BotAIThinkIntercept<T>) -> (),
}

--- BotAI.Think as a guard receives it: read-only, and valid only while the handler runs.
export type BotAIThinkGuard<T = BotAI> = {
	--- The BotAI instance thinking.
	read ai: T,
	--- The BotAI's type class.
	read aiType: BotAIType,
	--- The bot character.
	read character: Character,
	--- The BotSpawn component that created this bot, or nil.
	read spawner: BotSpawn?,
	--- Seconds elapsed since this bot's previous Think step.
	read deltaTime: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: BotAIThinkGuard<T>) -> (),
}

--- A character died. It has not respawned yet.
export type CharacterDiedEvent = {
	--- The character that died.
	read character: Character,
	--- The player whose character died, or nil for a bot.
	read player: Player?,
	--- The character that dealt the killing damage, or nil when the world did. It
	--- can be the one that died.
	read killer: Character?,
	--- The player who dealt the killing damage, or nil when a bot or the world did.
	read killerPlayer: Player?,
}

--- A character is about to drop an item, placeable stack, or weapon resource.
--- Cancelling keeps it in their inventory.
export type CharacterDropItemEvent = {
	--- The character dropping the item, stack, or resource.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- "Item", "Brick", "Entity", "Prefab", or "Resource".
	read kind: string,
	--- Stack size or resource amount being dropped. Always 1 when `infinite` is
	--- true.
	read count: number,
	--- True when dropping an infinite placeable stack.
	read infinite: boolean,
	--- True when dropped on death rather than manually by the character.
	read fromDeath: boolean,
	--- The item instance being dropped when `kind` is "Item", or nil otherwise.
	read item: Item?,
	--- The item type when `kind` is "Item", or nil otherwise.
	read itemType: ItemType?,
	--- The brick type when `kind` is "Brick", or nil otherwise.
	read brickType: BrickType?,
	--- The entity type when `kind` is "Entity", or nil otherwise.
	read entityType: EntityType?,
	--- The weapon resource when `kind` is "Resource", or nil otherwise.
	read resource: WeaponResource?,
	--- World-space spawn location for the drop; handlers in Intercept may modify
	--- this.
	read location: Vector3,
	--- Initial velocity of the drop; handlers in Intercept may modify this.
	read velocity: Vector3,
	--- The spawned drop actor. Nil during Guard and Intercept; set in Observe.
	read drop: Drop?,
	--- Optional status message shown to the player when an Intercept handler
	--- cancels a manual drop.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Character.DropItem:Where.
export type CharacterDropItemFilter = {
	character: string?,
	kind: string?,
	itemType: (string | ItemType)?,
	resource: (string | WeaponResource)?,
}

--- Character.DropItem as an Intercept handler receives it. It is valid only while the handler runs.
export type CharacterDropItemIntercept = {
	--- The character dropping the item, stack, or resource.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- "Item", "Brick", "Entity", "Prefab", or "Resource".
	read kind: string,
	--- Stack size or resource amount being dropped. Always 1 when `infinite` is
	--- true.
	read count: number,
	--- True when dropping an infinite placeable stack.
	read infinite: boolean,
	--- True when dropped on death rather than manually by the character.
	read fromDeath: boolean,
	--- The item instance being dropped when `kind` is "Item", or nil otherwise.
	read item: Item?,
	--- The item type when `kind` is "Item", or nil otherwise.
	read itemType: ItemType?,
	--- The brick type when `kind` is "Brick", or nil otherwise.
	read brickType: BrickType?,
	--- The entity type when `kind` is "Entity", or nil otherwise.
	read entityType: EntityType?,
	--- The weapon resource when `kind` is "Resource", or nil otherwise.
	read resource: WeaponResource?,
	--- World-space spawn location for the drop; handlers in Intercept may modify
	--- this.
	location: Vector3,
	--- Initial velocity of the drop; handlers in Intercept may modify this.
	velocity: Vector3,
	--- The spawned drop actor. Nil during Guard and Intercept; set in Observe.
	read drop: Drop?,
	--- Optional status message shown to the player when an Intercept handler
	--- cancels a manual drop.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterDropItemIntercept) -> (),
}

--- Character.DropItem as a guard receives it: read-only, and valid only while the handler runs.
export type CharacterDropItemGuard = {
	--- The character dropping the item, stack, or resource.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- "Item", "Brick", "Entity", "Prefab", or "Resource".
	read kind: string,
	--- Stack size or resource amount being dropped. Always 1 when `infinite` is
	--- true.
	read count: number,
	--- True when dropping an infinite placeable stack.
	read infinite: boolean,
	--- True when dropped on death rather than manually by the character.
	read fromDeath: boolean,
	--- The item instance being dropped when `kind` is "Item", or nil otherwise.
	read item: Item?,
	--- The item type when `kind` is "Item", or nil otherwise.
	read itemType: ItemType?,
	--- The brick type when `kind` is "Brick", or nil otherwise.
	read brickType: BrickType?,
	--- The entity type when `kind` is "Entity", or nil otherwise.
	read entityType: EntityType?,
	--- The weapon resource when `kind` is "Resource", or nil otherwise.
	read resource: WeaponResource?,
	--- World-space spawn location for the drop; handlers in Intercept may modify
	--- this.
	read location: Vector3,
	--- Initial velocity of the drop; handlers in Intercept may modify this.
	read velocity: Vector3,
	--- The spawned drop actor. Nil during Guard and Intercept; set in Observe.
	read drop: Drop?,
	--- Optional status message shown to the player when an Intercept handler
	--- cancels a manual drop.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterDropItemGuard) -> (),
}

--- A character is about to sit in a seat brick. Cancelling keeps the character out
--- of the seat.
export type CharacterEnterSeatEvent = {
	--- The character entering the seat.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- The seat brick being entered.
	read seatBrick: Brick,
	--- The grid owning the seat brick.
	read grid: Grid?,
	--- Control mode configured on the seat.
	read seatMode: SeatMode,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Character.EnterSeat:Where.
export type CharacterEnterSeatFilter = {
	character: string?,
}

--- Character.EnterSeat as an Intercept handler receives it. It is valid only while the handler runs.
export type CharacterEnterSeatIntercept = {
	--- The character entering the seat.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- The seat brick being entered.
	read seatBrick: Brick,
	--- The grid owning the seat brick.
	read grid: Grid?,
	--- Control mode configured on the seat.
	read seatMode: SeatMode,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterEnterSeatIntercept) -> (),
}

--- Character.EnterSeat as a guard receives it: read-only, and valid only while the handler runs.
export type CharacterEnterSeatGuard = {
	--- The character entering the seat.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- The seat brick being entered.
	read seatBrick: Brick,
	--- The grid owning the seat brick.
	read grid: Grid?,
	--- Control mode configured on the seat.
	read seatMode: SeatMode,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterEnterSeatGuard) -> (),
}

--- A character exited a seat brick.
export type CharacterExitSeatEvent = {
	--- The character that exited the seat.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- The exited seat brick. Dead if it was destroyed.
	read seatBrick: Brick?,
	--- The grid owning the seat brick, or nil if the brick was already destroyed.
	read grid: Grid?,
	--- Control mode configured on the seat.
	read seatMode: SeatMode,
}

--- Filter table passed to Character.ExitSeat:Where.
export type CharacterExitSeatFilter = {
	character: string?,
}

--- A living character is about to be healed. Handlers in Intercept may change
--- amount or cancel.
export type CharacterHealEvent = {
	--- The character being healed.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Health to restore; handlers in Intercept may modify this. Observe sees what
	--- was actually restored.
	read amount: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Character.Heal as an Intercept handler receives it. It is valid only while the handler runs.
export type CharacterHealIntercept = {
	--- The character being healed.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Health to restore; handlers in Intercept may modify this. Observe sees what
	--- was actually restored.
	amount: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterHealIntercept) -> (),
}

--- Character.Heal as a guard receives it: read-only, and valid only while the handler runs.
export type CharacterHealGuard = {
	--- The character being healed.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Health to restore; handlers in Intercept may modify this. Observe sees what
	--- was actually restored.
	read amount: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterHealGuard) -> (),
}

--- Raised when a character attempts to interact with a brick or character on the
--- server.
export type CharacterInteractEvent = {
	--- The interacting character.
	read character: Character,
	--- The brick being interacted with.
	read brick: Brick?,
	--- The character being interacted with, if any.
	read target: Character?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Character.Interact:Where.
export type CharacterInteractFilter = {
	character: string?,
}

--- Character.Interact as an Intercept handler receives it. It is valid only while the handler runs.
export type CharacterInteractIntercept = {
	--- The interacting character.
	read character: Character,
	--- The brick being interacted with.
	read brick: Brick?,
	--- The character being interacted with, if any.
	read target: Character?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterInteractIntercept) -> (),
}

--- Character.Interact as a guard receives it: read-only, and valid only while the handler runs.
export type CharacterInteractGuard = {
	--- The interacting character.
	read character: Character,
	--- The brick being interacted with.
	read brick: Brick?,
	--- The character being interacted with, if any.
	read target: Character?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: CharacterInteractGuard) -> (),
}

--- Raised on the target character when another character interacts with it on the
--- server.
export type CharacterInteractedEvent = {
	--- The character that was interacted with.
	read character: Character,
	--- The player controlling the target character, or nil for a bot.
	read player: Player?,
	--- The character that initiated the interaction.
	read interactor: Character,
	--- The player controlling the interacting character, or nil when a bot
	--- interacted.
	read interactorPlayer: Player?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
}

--- Filter table passed to Character.Interacted:Where.
export type CharacterInteractedFilter = {
	character: string?,
}

--- A character landed on a surface after falling or jumping.
export type CharacterLandedEvent = {
	--- The character that landed.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- World-space location of the landing impact at the character's feet.
	read location: Vector3,
	--- Surface normal at the landing impact.
	read normal: Vector3,
	--- World-space velocity at the moment of landing.
	read velocity: Vector3,
	--- Downward speed along gravity at the moment of landing, in cm/s.
	read fallSpeed: number,
	--- True when the airborne phase began with a jump rather than walking off a
	--- ledge.
	read fromJump: boolean,
}

--- A character entered the world: a player's after a spawn or respawn, or a bot's.
--- It is possessed and has its starting inventory.
export type CharacterSpawnedEvent = {
	--- The new character.
	read character: Character,
	--- The player it belongs to, or nil for a bot.
	read player: Player?,
}

--- A custom Content.ChatCommand was invoked with valid arguments and permissions.
export type ChatCommandCalledEvent<T = { read [string]: any }> = {
	--- The Content.ChatCommand type that matched.
	read command: ChatCommandType,
	--- The player who ran the command, or nil when invoked from the server console.
	read player: Player?,
	--- Lowercased command name (or alias) that was typed, without the leading
	--- slash.
	read name: string,
	--- Trimmed argument string after the command name.
	read rawArgs: string,
	--- Parsed command arguments keyed by declared field name, or an empty table
	--- when rawArgs is true or no fields are declared.
	read args: T,
}

--- Filter table passed to ChatCommand.Called:Where.
export type ChatCommandCalledFilter = {
	command: (string | ChatCommandType)?,
	name: string?,
}

--- Raised after a script component attaches to a brick (also replayed for existing
--- components on script load/reload).
export type ComponentAttachedEvent<T = Component> = {
	--- The attached component's type.
	read componentType: ComponentType,
	--- The attached component instance.
	read component: T,
	--- The brick the component attached to.
	read brick: Brick,
}

--- Filter table passed to ComponentType.Attached:Where.
export type ComponentAttachedFilter = {
	componentType: (string | ComponentType)?,
}

--- Raised after a field on a script component changes.
export type ComponentChangedEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance whose field changed.
	read component: T,
	--- The name of the field that changed.
	read field: string,
}

--- Filter table passed to ComponentType.Changed:Where.
export type ComponentChangedFilter = {
	componentType: (string | ComponentType)?,
	field: string?,
}

--- Raised when a brick carrying a damage-enabled script component takes damage.
export type ComponentDamageEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance on the damaged brick.
	read component: T,
	--- Damage amount dealt.
	read damage: number,
	--- Attacking character, or nil.
	read attacker: Character?,
	--- Attacking player, or nil.
	read attackerPlayer: Player?,
	--- Damage type class, or nil.
	read damageType: DamageType?,
	--- Weapon item that dealt the damage, or nil.
	read weapon: Item?,
}

--- Filter table passed to ComponentType.Damage:Where.
export type ComponentDamageFilter = {
	componentType: (string | ComponentType)?,
	damageType: (string | DamageType)?,
}

--- Raised after a script component detaches from a brick.
export type ComponentDetachedEvent = {
	--- The detached component's type.
	read componentType: ComponentType,
	--- The brick the component detached from.
	read brick: Brick?,
}

--- Filter table passed to ComponentType.Detached:Where.
export type ComponentDetachedFilter = {
	componentType: (string | ComponentType)?,
}

--- Raised synchronously during wire execution before a script component's outputs
--- propagate.
export type ComponentExecuteEvent<T = Component> = {
	--- The component type executing.
	read componentType: ComponentType,
	--- The component instance executing.
	read component: T,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to ComponentType.Execute:Where.
export type ComponentExecuteFilter = {
	componentType: (string | ComponentType)?,
}

--- ComponentType.Execute as an Intercept handler receives it. It is valid only while the handler runs.
export type ComponentExecuteIntercept<T = Component> = {
	--- The component type executing.
	read componentType: ComponentType,
	--- The component instance executing.
	read component: T,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ComponentExecuteIntercept<T>) -> (),
}

--- ComponentType.Execute as a guard receives it: read-only, and valid only while the handler runs.
export type ComponentExecuteGuard<T = Component> = {
	--- The component type executing.
	read componentType: ComponentType,
	--- The component instance executing.
	read component: T,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ComponentExecuteGuard<T>) -> (),
}

--- Raised when a character begins interacting with a brick carrying an interactable
--- script component.
export type ComponentInteractEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance interacted with.
	read component: T,
	--- The interacting character, or nil.
	read character: Character?,
	--- True when triggered through the nearby-interact sweep rather than aim.
	read nearby: boolean,
}

--- Filter table passed to ComponentType.Interact:Where.
export type ComponentInteractFilter = {
	componentType: (string | ComponentType)?,
}

--- Raised when a character releases interaction on a brick carrying an interactable
--- script component.
export type ComponentInteractReleaseEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance whose interaction ended.
	read component: T,
	--- The character that released interaction, or nil.
	read character: Character?,
}

--- Filter table passed to ComponentType.InteractRelease:Where.
export type ComponentInteractReleaseFilter = {
	componentType: (string | ComponentType)?,
}

--- Raised synchronously on load when a script component was saved with an older
--- version than its current definition.
export type ComponentMigrateEvent<T = Component> = {
	--- The component type being migrated.
	read componentType: ComponentType,
	--- The loaded component instance to update in place.
	read component: T,
	--- Component version stored in the save, or 0 for saves predating component
	--- versions.
	read fromVersion: number,
	--- Current version declared by the component type definition.
	read toVersion: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to ComponentType.Migrate:Where.
export type ComponentMigrateFilter = {
	componentType: (string | ComponentType)?,
}

--- ComponentType.Migrate as an Intercept handler receives it. It is valid only while the handler runs.
export type ComponentMigrateIntercept<T = Component> = {
	--- The component type being migrated.
	read componentType: ComponentType,
	--- The loaded component instance to update in place.
	read component: T,
	--- Component version stored in the save, or 0 for saves predating component
	--- versions.
	read fromVersion: number,
	--- Current version declared by the component type definition.
	read toVersion: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ComponentMigrateIntercept<T>) -> (),
}

--- ComponentType.Migrate as a guard receives it: read-only, and valid only while the handler runs.
export type ComponentMigrateGuard<T = Component> = {
	--- The component type being migrated.
	read componentType: ComponentType,
	--- The loaded component instance to update in place.
	read component: T,
	--- Component version stored in the save, or 0 for saves predating component
	--- versions.
	read fromVersion: number,
	--- Current version declared by the component type definition.
	read toVersion: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ComponentMigrateGuard<T>) -> (),
}

--- Raised when a character begins touching a brick carrying a touch-enabled script
--- component.
export type ComponentTouchEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance touched.
	read component: T,
	--- The touching character, or nil.
	read character: Character?,
}

--- Filter table passed to ComponentType.Touch:Where.
export type ComponentTouchFilter = {
	componentType: (string | ComponentType)?,
}

--- Raised when a character stops touching a brick carrying a touch-enabled script
--- component.
export type ComponentTouchEndEvent<T = Component> = {
	--- The component's type.
	read componentType: ComponentType,
	--- The component instance no longer touched.
	read component: T,
	--- The character that stopped touching, or nil.
	read character: Character?,
}

--- Filter table passed to ComponentType.TouchEnd:Where.
export type ComponentTouchEndFilter = {
	componentType: (string | ComponentType)?,
}

--- A world drop was removed without being picked up (expired, evicted, cleared,
--- taken back, or deleted).
export type DropRemovedEvent = {
	--- The removed drop. The handle is dead when a handler runs.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The player who dropped it, else nil.
	read dropper: Player?,
	--- Stack size or resource amount when removed.
	read count: number,
	--- Whether it was an infinite stack.
	read infinite: boolean,
	--- World-space position where the drop was removed.
	read location: Vector3,
	--- Why the drop was removed.
	read reason: DropRemoveReason,
}

--- Filter table passed to Drop.Removed:Where.
export type DropRemovedFilter = {
	kind: string?,
	itemType: (string | ItemType)?,
	entityType: (string | EntityType)?,
	resource: (string | WeaponResource)?,
}

--- A world drop entered the world.
export type DropSpawnedEvent = {
	--- The newly spawned drop.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The player who dropped it, else nil.
	read dropper: Player?,
	--- How the drop was created.
	read cause: DropCause,
	--- Stack size, or amount of a weapon resource.
	read count: number,
	--- Whether taking it gives an infinite stack.
	read infinite: boolean,
}

--- Filter table passed to Drop.Spawned:Where.
export type DropSpawnedFilter = {
	kind: string?,
	itemType: (string | ItemType)?,
	entityType: (string | EntityType)?,
	resource: (string | WeaponResource)?,
}

--- A character picked up part or all of a world drop.
export type DropTakenEvent = {
	--- The drop taken from.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The character that picked up the drop.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- How many items or units were taken.
	read countTaken: number,
	--- How many items or units remain in the drop.
	read remaining: number,
	--- True when the entire drop was consumed.
	read consumed: boolean,
}

--- Filter table passed to Drop.Taken:Where.
export type DropTakenFilter = {
	kind: string?,
	itemType: (string | ItemType)?,
	entityType: (string | EntityType)?,
	resource: (string | WeaponResource)?,
}

--- A character is about to pick up a world drop. Cancelling prevents the drop from
--- being picked up and skips `Observe` handlers.
export type DropTouchEvent = {
	--- The drop being touched.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The character touching the drop.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Drop.Touch:Where.
export type DropTouchFilter = {
	kind: string?,
	itemType: (string | ItemType)?,
	entityType: (string | EntityType)?,
	resource: (string | WeaponResource)?,
}

--- Drop.Touch as an Intercept handler receives it. It is valid only while the handler runs.
export type DropTouchIntercept = {
	--- The drop being touched.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The character touching the drop.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: DropTouchIntercept) -> (),
}

--- Drop.Touch as a guard receives it: read-only, and valid only while the handler runs.
export type DropTouchGuard = {
	--- The drop being touched.
	read drop: Drop,
	--- "Brick", "Entity", "Prefab", "Item" or "Resource".
	read kind: string,
	--- The item type of an item drop, else nil.
	read itemType: ItemType?,
	--- The entity type of an entity drop, else nil.
	read entityType: EntityType?,
	--- The weapon resource of a resource drop, else nil.
	read resource: WeaponResource?,
	--- The brick type of a brick drop, else nil.
	read brickType: BrickType?,
	--- The character touching the drop.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: DropTouchGuard) -> (),
}

--- An entity is about to take damage.
export type EntityDamageEvent = {
	--- The entity taking damage.
	read entity: Entity,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots or the world.
	read attackerPlayer: Player?,
	--- The weapon that caused the damage, or nil.
	read weapon: Weapon?,
	--- The weapon type that caused the damage, or nil.
	read weaponType: WeaponType?,
	--- The damage type, or nil.
	read damageType: DamageType?,
	--- Damage to apply. Handlers in Intercept may modify this.
	read amount: number,
	--- World-space impact or blast location.
	read location: Vector3,
	--- Direction the damage came from.
	read direction: Vector3,
	--- Hit bone name for point damage, or empty.
	read bone: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Entity.Damage:Where.
export type EntityDamageFilter = {
	entity: (string | ItemType | PickupType | ProjectileType | WeaponType)?,
	weaponType: (string | WeaponType)?,
	damageType: (string | DamageType)?,
}

--- Entity.Damage as an Intercept handler receives it. It is valid only while the handler runs.
export type EntityDamageIntercept = {
	--- The entity taking damage.
	read entity: Entity,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots or the world.
	read attackerPlayer: Player?,
	--- The weapon that caused the damage, or nil.
	read weapon: Weapon?,
	--- The weapon type that caused the damage, or nil.
	read weaponType: WeaponType?,
	--- The damage type, or nil.
	read damageType: DamageType?,
	--- Damage to apply. Handlers in Intercept may modify this.
	amount: number,
	--- World-space impact or blast location.
	read location: Vector3,
	--- Direction the damage came from.
	read direction: Vector3,
	--- Hit bone name for point damage, or empty.
	read bone: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: EntityDamageIntercept) -> (),
}

--- Entity.Damage as a guard receives it: read-only, and valid only while the handler runs.
export type EntityDamageGuard = {
	--- The entity taking damage.
	read entity: Entity,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots or the world.
	read attackerPlayer: Player?,
	--- The weapon that caused the damage, or nil.
	read weapon: Weapon?,
	--- The weapon type that caused the damage, or nil.
	read weaponType: WeaponType?,
	--- The damage type, or nil.
	read damageType: DamageType?,
	--- Damage to apply. Handlers in Intercept may modify this.
	read amount: number,
	--- World-space impact or blast location.
	read location: Vector3,
	--- Direction the damage came from.
	read direction: Vector3,
	--- Hit bone name for point damage, or empty.
	read bone: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: EntityDamageGuard) -> (),
}

--- An explosion is about to detonate on the server.
export type ExplosionDetonateEvent = {
	--- The explosion's type.
	read explosionType: ExplosionType,
	--- The player who caused this explosion, or nil.
	read instigator: Player?,
	--- World-space detonation center.
	read location: Vector3,
	--- Surface normal at detonation.
	read normal: Vector3,
	--- Scaled outer blast radius.
	read radius: number,
	--- Multiplier applied to radial damage. Handlers in Intercept may modify this.
	read damageMultiplier: number,
	--- Scale of the brick carving radius relative to the blast radius. Handlers in
	--- Intercept may modify this.
	read brickDestructionRadiusScale: number,
	--- Whether this explosion digs terrain when enabled by game settings. Handlers
	--- in Intercept may modify this.
	read digTerrain: boolean,
	--- Whether this explosion spawns its configured sub-projectiles. Handlers in
	--- Intercept may modify this.
	read spawnProjectiles: boolean,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Explosion.Detonate:Where.
export type ExplosionDetonateFilter = {
	explosionType: (string | ExplosionType)?,
}

--- Explosion.Detonate as an Intercept handler receives it. It is valid only while the handler runs.
export type ExplosionDetonateIntercept = {
	--- The explosion's type.
	read explosionType: ExplosionType,
	--- The player who caused this explosion, or nil.
	read instigator: Player?,
	--- World-space detonation center.
	read location: Vector3,
	--- Surface normal at detonation.
	read normal: Vector3,
	--- Scaled outer blast radius.
	read radius: number,
	--- Multiplier applied to radial damage. Handlers in Intercept may modify this.
	damageMultiplier: number,
	--- Scale of the brick carving radius relative to the blast radius. Handlers in
	--- Intercept may modify this.
	brickDestructionRadiusScale: number,
	--- Whether this explosion digs terrain when enabled by game settings. Handlers
	--- in Intercept may modify this.
	digTerrain: boolean,
	--- Whether this explosion spawns its configured sub-projectiles. Handlers in
	--- Intercept may modify this.
	spawnProjectiles: boolean,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ExplosionDetonateIntercept) -> (),
}

--- Explosion.Detonate as a guard receives it: read-only, and valid only while the handler runs.
export type ExplosionDetonateGuard = {
	--- The explosion's type.
	read explosionType: ExplosionType,
	--- The player who caused this explosion, or nil.
	read instigator: Player?,
	--- World-space detonation center.
	read location: Vector3,
	--- Surface normal at detonation.
	read normal: Vector3,
	--- Scaled outer blast radius.
	read radius: number,
	--- Multiplier applied to radial damage. Handlers in Intercept may modify this.
	read damageMultiplier: number,
	--- Scale of the brick carving radius relative to the blast radius. Handlers in
	--- Intercept may modify this.
	read brickDestructionRadiusScale: number,
	--- Whether this explosion digs terrain when enabled by game settings. Handlers
	--- in Intercept may modify this.
	read digTerrain: boolean,
	--- Whether this explosion spawns its configured sub-projectiles. Handlers in
	--- Intercept may modify this.
	read spawnProjectiles: boolean,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ExplosionDetonateGuard) -> (),
}

--- The world finished loading. Every saved brick and entity exists; the game mode
--- has not started and no player has joined.
export type GameLoadedEvent = {
}

--- A round ended because the next round is starting or the game mode was reset.
export type RoundEndedEvent = {
	--- The number of the round that ended.
	read round: number,
	--- True when the round was ended by resetting the game mode back to round 1.
	read isReset: boolean,
}

--- A round outcome was decided (player win, team win, mixed win, or draw).
export type RoundResolvedEvent = {
	--- The round that was decided.
	read round: number,
	--- Whether a player, team, mixed set, or nobody won.
	read result: RoundEndResult,
	--- Winning players, or empty for a draw or pure team win.
	read players: {Player},
	--- Winning teams, or empty for a draw or pure player win.
	read teams: {Team},
	--- True when this round ends the match and the next round wraps to 1.
	read isFinal: boolean,
}

--- A round started. Its number is set and everyone has been respawned.
export type RoundStartedEvent = {
	--- The number of the round that started.
	read round: number,
	--- True when this round begins a new match (initial start, match wrap to round
	--- 1, or reset).
	read isNewGame: boolean,
}

--- The round's TimeLimit rule expired. Cancelling skips the rule's default
--- round-end outcome.
export type GameModeTimeUpEvent = {
	--- The TimeLimit rule whose timer expired.
	read rule: GameRule,
	--- The round whose timer expired.
	read round: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- GameMode.TimeUp as an Intercept handler receives it. It is valid only while the handler runs.
export type GameModeTimeUpIntercept = {
	--- The TimeLimit rule whose timer expired.
	read rule: GameRule,
	--- The round whose timer expired.
	read round: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: GameModeTimeUpIntercept) -> (),
}

--- GameMode.TimeUp as a guard receives it: read-only, and valid only while the handler runs.
export type GameModeTimeUpGuard = {
	--- The TimeLimit rule whose timer expired.
	read rule: GameRule,
	--- The round whose timer expired.
	read round: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: GameModeTimeUpGuard) -> (),
}

--- A game rule was added to the game mode, a team, or a character.
export type GameRuleAddedEvent<T = GameRule> = {
	--- The newly active rule instance.
	read rule: T,
	--- The rule's type class.
	read ruleType: GameRuleType,
	--- The owning team, or nil for mode-wide and character rules.
	read team: Team?,
	--- The owning character, or nil for mode-wide and team rules.
	read character: Character?,
}

--- Filter table passed to GameRule.Added:Where.
export type GameRuleAddedFilter = {
	ruleType: (string | GameRuleType)?,
}

--- A game rule was removed from the game mode, a team, or a character.
export type GameRuleRemovedEvent<T = GameRule> = {
	--- The rule instance that was removed.
	read rule: T,
	--- The rule's type class.
	read ruleType: GameRuleType,
	--- The owning team, or nil for mode-wide and character rules.
	read team: Team?,
	--- The owning character, or nil for mode-wide and team rules.
	read character: Character?,
}

--- Filter table passed to GameRule.Removed:Where.
export type GameRuleRemovedFilter = {
	ruleType: (string | GameRuleType)?,
}

--- Aggregate destruction event raised once per affected grid per destruction op on
--- the server.
export type GridDestructionEvent = {
	--- The grid that lost bricks, or nil if the op emptied and destroyed it.
	read grid: Grid?,
	--- Number of bricks killed or deleted from this grid in this operation.
	read destroyedCount: number,
	--- Number of bricks detached onto new grids in this operation.
	read detachedCount: number,
	--- Live bricks remaining on Grid after this operation.
	read liveCount: number,
	--- Live bricks remaining on Grid after this operation that destruction can
	--- remove, leaving out indestructible ones.
	read destructibleCount: number,
	--- Newly spawned detached grids on split, or empty when none were created.
	read detachedGrids: {Grid},
}

--- Filter table passed to Grid.Destruction:Where.
export type GridDestructionFilter = {
	grid: string?,
}

--- A character put away an item.
export type ItemUnwieldedEvent<T = Item> = {
	--- The item instance put away.
	read item: T,
	--- The item's type.
	read itemType: ItemType,
	--- The character that put the item away.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
}

--- Filter table passed to Item.Unwielded:Where.
export type ItemUnwieldedFilter = {
	itemType: (string | ItemType)?,
}

--- A character wielded an item.
export type ItemWieldedEvent<T = Item> = {
	--- The item instance now held.
	read item: T,
	--- The item's type.
	read itemType: ItemType,
	--- The character holding the item.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
}

--- Filter table passed to Item.Wielded:Where.
export type ItemWieldedFilter = {
	itemType: (string | ItemType)?,
}

--- A character collected a pickup, either by touching it or via
--- `pickup:Take(character)`.
export type PickupTakenEvent<T = Pickup> = {
	--- The pickup instance that was taken.
	read pickup: T,
	--- The pickup's type.
	read pickupType: PickupType,
	--- The character that took the pickup.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
}

--- Filter table passed to Pickup.Taken:Where.
export type PickupTakenFilter = {
	pickupType: (string | PickupType)?,
}

--- A character touched an enabled pickup. Cancelling prevents the pickup from being
--- collected and skips `Observe` handlers.
export type PickupTouchEvent<T = Pickup> = {
	--- The pickup instance that was touched.
	read pickup: T,
	--- The pickup's type.
	read pickupType: PickupType,
	--- The character touching the pickup.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Pickup.Touch:Where.
export type PickupTouchFilter = {
	pickupType: (string | PickupType)?,
}

--- Pickup.Touch as an Intercept handler receives it. It is valid only while the handler runs.
export type PickupTouchIntercept<T = Pickup> = {
	--- The pickup instance that was touched.
	read pickup: T,
	--- The pickup's type.
	read pickupType: PickupType,
	--- The character touching the pickup.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PickupTouchIntercept<T>) -> (),
}

--- Pickup.Touch as a guard receives it: read-only, and valid only while the handler runs.
export type PickupTouchGuard<T = Pickup> = {
	--- The pickup instance that was touched.
	read pickup: T,
	--- The pickup's type.
	read pickupType: PickupType,
	--- The character touching the pickup.
	read character: Character,
	--- The player controlling the character, or nil for a bot.
	read player: Player?,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PickupTouchGuard<T>) -> (),
}

--- A player is saying something in chat to everyone. Commands and team chat are not
--- raised here.
export type PlayerChatEvent = {
	--- The player who is talking.
	read player: Player,
	--- What the player says as plain text. Empty messages are not sent.
	read message: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Player.Chat as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerChatIntercept = {
	--- The player who is talking.
	read player: Player,
	--- What the player says as plain text. Empty messages are not sent.
	message: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerChatIntercept) -> (),
}

--- Player.Chat as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerChatGuard = {
	--- The player who is talking.
	read player: Player,
	--- What the player says as plain text. Empty messages are not sent.
	read message: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerChatGuard) -> (),
}

--- A player ran a /command in chat. Cancelling skips built-in command dispatch.
export type PlayerCommandEvent = {
	--- The player who entered the command.
	read player: Player,
	--- Lowercased command name without the leading slash.
	read command: string,
	--- Trimmed argument string after the command.
	read args: string,
	--- Original chat message starting with '/'.
	read raw: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.Command:Where.
export type PlayerCommandFilter = {
	player: string?,
	command: string?,
}

--- Player.Command as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerCommandIntercept = {
	--- The player who entered the command.
	read player: Player,
	--- Lowercased command name without the leading slash.
	read command: string,
	--- Trimmed argument string after the command.
	read args: string,
	--- Original chat message starting with '/'.
	read raw: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerCommandIntercept) -> (),
}

--- Player.Command as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerCommandGuard = {
	--- The player who entered the command.
	read player: Player,
	--- Lowercased command name without the leading slash.
	read command: string,
	--- Trimmed argument string after the command.
	read args: string,
	--- Original chat message starting with '/'.
	read raw: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerCommandGuard) -> (),
}

--- A player is deleting a selection with the selector tool. Cancelling blocks
--- deletion.
export type PlayerDeleteBricksEvent = {
	--- The player deleting the selection.
	read player: Player,
	--- Selected brick count in Guard and Intercept. Actual bricks deleted in
	--- Observe.
	read brickCount: number,
	--- Selected entity count in Guard and Intercept. Actual entities deleted in
	--- Observe.
	read entityCount: number,
	--- Optional status message shown when an Intercept handler cancels deletion.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.DeleteBricks:Where.
export type PlayerDeleteBricksFilter = {
	player: string?,
}

--- Player.DeleteBricks as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerDeleteBricksIntercept = {
	--- The player deleting the selection.
	read player: Player,
	--- Selected brick count in Guard and Intercept. Actual bricks deleted in
	--- Observe.
	read brickCount: number,
	--- Selected entity count in Guard and Intercept. Actual entities deleted in
	--- Observe.
	read entityCount: number,
	--- Optional status message shown when an Intercept handler cancels deletion.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerDeleteBricksIntercept) -> (),
}

--- Player.DeleteBricks as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerDeleteBricksGuard = {
	--- The player deleting the selection.
	read player: Player,
	--- Selected brick count in Guard and Intercept. Actual bricks deleted in
	--- Observe.
	read brickCount: number,
	--- Selected entity count in Guard and Intercept. Actual entities deleted in
	--- Observe.
	read entityCount: number,
	--- Optional status message shown when an Intercept handler cancels deletion.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerDeleteBricksGuard) -> (),
}

--- A player is hammering a brick with the hammer tool. Cancelling blocks deletion.
export type PlayerHammerBrickEvent = {
	--- The player hammering the brick.
	read player: Player,
	--- The brick being hammered. Dead in Observe once deleted.
	read brick: Brick?,
	--- Persistent id of the hammered brick.
	read brickId: BrickId,
	--- The grid owning the hammered brick.
	read grid: Grid?,
	--- The hammered brick's type.
	read brickType: BrickType?,
	--- The hammered brick's asset.
	read brickAsset: BrickAsset?,
	--- World-space location of the hammered brick.
	read location: Vector3,
	--- Optional status message shown when an Intercept handler cancels deletion.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.HammerBrick:Where.
export type PlayerHammerBrickFilter = {
	player: string?,
}

--- Player.HammerBrick as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerHammerBrickIntercept = {
	--- The player hammering the brick.
	read player: Player,
	--- The brick being hammered. Dead in Observe once deleted.
	read brick: Brick?,
	--- Persistent id of the hammered brick.
	read brickId: BrickId,
	--- The grid owning the hammered brick.
	read grid: Grid?,
	--- The hammered brick's type.
	read brickType: BrickType?,
	--- The hammered brick's asset.
	read brickAsset: BrickAsset?,
	--- World-space location of the hammered brick.
	read location: Vector3,
	--- Optional status message shown when an Intercept handler cancels deletion.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerHammerBrickIntercept) -> (),
}

--- Player.HammerBrick as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerHammerBrickGuard = {
	--- The player hammering the brick.
	read player: Player,
	--- The brick being hammered. Dead in Observe once deleted.
	read brick: Brick?,
	--- Persistent id of the hammered brick.
	read brickId: BrickId,
	--- The grid owning the hammered brick.
	read grid: Grid?,
	--- The hammered brick's type.
	read brickType: BrickType?,
	--- The hammered brick's asset.
	read brickAsset: BrickAsset?,
	--- World-space location of the hammered brick.
	read location: Vector3,
	--- Optional status message shown when an Intercept handler cancels deletion.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerHammerBrickGuard) -> (),
}

--- A player joined the server. Their account data and team are set; their character
--- is set or nil.
export type PlayerJoinedEvent = {
	--- The player who joined.
	read player: Player,
}

--- A player left the server and is off their team.
export type PlayerLeftEvent = {
	--- The player who left. The handle is dead when a handler runs.
	read player: Player,
	--- The player's account id.
	read userId: UserId,
	--- The player's display name.
	read displayName: string,
}

--- A player is placing bricks with the placer tool. Cancelling blocks placement.
export type PlayerPlaceBricksEvent = {
	--- The player placing bricks.
	read player: Player,
	--- The brick type being placed.
	read brickType: BrickType,
	--- The brick asset being placed.
	read brickAsset: BrickAsset,
	--- Target grid, or nil when creating a new movable grid.
	read grid: Grid?,
	--- Grid-space origin of the placement.
	read position: Vector3i,
	--- World-space origin of the placement.
	read location: Vector3,
	--- Brick orientation.
	read orientation: Orientation,
	--- Dimensions of the placed volume in brick instances.
	read volumeSize: Vector3i,
	--- Requested brick count in Guard and Intercept. Actual bricks placed in
	--- Observe.
	read count: number,
	--- Brick color and alpha.
	read color: ByteColor,
	--- Brick material.
	read material: BrickMaterial,
	--- Optional status message shown when an Intercept handler cancels placement.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.PlaceBricks:Where.
export type PlayerPlaceBricksFilter = {
	player: string?,
}

--- Player.PlaceBricks as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerPlaceBricksIntercept = {
	--- The player placing bricks.
	read player: Player,
	--- The brick type being placed.
	read brickType: BrickType,
	--- The brick asset being placed.
	read brickAsset: BrickAsset,
	--- Target grid, or nil when creating a new movable grid.
	read grid: Grid?,
	--- Grid-space origin of the placement.
	read position: Vector3i,
	--- World-space origin of the placement.
	read location: Vector3,
	--- Brick orientation.
	read orientation: Orientation,
	--- Dimensions of the placed volume in brick instances.
	read volumeSize: Vector3i,
	--- Requested brick count in Guard and Intercept. Actual bricks placed in
	--- Observe.
	read count: number,
	--- Brick color and alpha.
	read color: ByteColor,
	--- Brick material.
	read material: BrickMaterial,
	--- Optional status message shown when an Intercept handler cancels placement.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPlaceBricksIntercept) -> (),
}

--- Player.PlaceBricks as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerPlaceBricksGuard = {
	--- The player placing bricks.
	read player: Player,
	--- The brick type being placed.
	read brickType: BrickType,
	--- The brick asset being placed.
	read brickAsset: BrickAsset,
	--- Target grid, or nil when creating a new movable grid.
	read grid: Grid?,
	--- Grid-space origin of the placement.
	read position: Vector3i,
	--- World-space origin of the placement.
	read location: Vector3,
	--- Brick orientation.
	read orientation: Orientation,
	--- Dimensions of the placed volume in brick instances.
	read volumeSize: Vector3i,
	--- Requested brick count in Guard and Intercept. Actual bricks placed in
	--- Observe.
	read count: number,
	--- Brick color and alpha.
	read color: ByteColor,
	--- Brick material.
	read material: BrickMaterial,
	--- Optional status message shown when an Intercept handler cancels placement.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPlaceBricksGuard) -> (),
}

--- A player is placing a prefab via transaction, the placer tool, or selector
--- paste. Cancelling blocks placement.
export type PlayerPlacePrefabEvent = {
	--- The player placing the prefab.
	read player: Player,
	--- The prefab being placed.
	read prefab: Prefab,
	--- Canonical prefab ID ("pkg:path" or "Prefabs/Uploads/<hash>.brz"), usable
	--- with :Where().
	read prefabId: PrefabId,
	--- Grid-space placement offset.
	read position: Vector3i,
	--- Placement orientation.
	read orientation: Orientation,
	--- Optional reason reported when an Intercept handler cancels placement.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.PlacePrefab:Where.
export type PlayerPlacePrefabFilter = {
	player: string?,
	prefabId: PrefabId?,
}

--- Player.PlacePrefab as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerPlacePrefabIntercept = {
	--- The player placing the prefab.
	read player: Player,
	--- The prefab being placed.
	read prefab: Prefab,
	--- Canonical prefab ID ("pkg:path" or "Prefabs/Uploads/<hash>.brz"), usable
	--- with :Where().
	read prefabId: PrefabId,
	--- Grid-space placement offset.
	read position: Vector3i,
	--- Placement orientation.
	read orientation: Orientation,
	--- Optional reason reported when an Intercept handler cancels placement.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPlacePrefabIntercept) -> (),
}

--- Player.PlacePrefab as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerPlacePrefabGuard = {
	--- The player placing the prefab.
	read player: Player,
	--- The prefab being placed.
	read prefab: Prefab,
	--- Canonical prefab ID ("pkg:path" or "Prefabs/Uploads/<hash>.brz"), usable
	--- with :Where().
	read prefabId: PrefabId,
	--- Grid-space placement offset.
	read position: Vector3i,
	--- Placement orientation.
	read orientation: Orientation,
	--- Optional reason reported when an Intercept handler cancels placement.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPlacePrefabGuard) -> (),
}

--- A player is about to respawn. Cancelling holds the player in spectator instead
--- of spawning a character.
export type PlayerPreRespawnEvent = {
	--- The player about to respawn.
	read player: Player,
	--- The team the player is spawning on.
	read team: Team,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.PreRespawn:Where.
export type PlayerPreRespawnFilter = {
	player: string?,
}

--- Player.PreRespawn as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerPreRespawnIntercept = {
	--- The player about to respawn.
	read player: Player,
	--- The team the player is spawning on.
	read team: Team,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPreRespawnIntercept) -> (),
}

--- Player.PreRespawn as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerPreRespawnGuard = {
	--- The player about to respawn.
	read player: Player,
	--- The team the player is spawning on.
	read team: Team,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerPreRespawnGuard) -> (),
}

--- A player reached a checkpoint brick. Cancelling prevents setting the checkpoint.
export type PlayerReachCheckpointEvent = {
	--- The player reaching the checkpoint.
	read player: Player,
	--- The checkpoint brick.
	read brick: Brick,
	--- True when this differs from the player's current checkpoint.
	read isNewCheckpoint: boolean,
	--- True when the player has no checkpoint set yet.
	read isFirstCheckpoint: boolean,
	--- Optional status message shown when an Intercept handler cancels activation.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.ReachCheckpoint:Where.
export type PlayerReachCheckpointFilter = {
	player: string?,
}

--- Player.ReachCheckpoint as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerReachCheckpointIntercept = {
	--- The player reaching the checkpoint.
	read player: Player,
	--- The checkpoint brick.
	read brick: Brick,
	--- True when this differs from the player's current checkpoint.
	read isNewCheckpoint: boolean,
	--- True when the player has no checkpoint set yet.
	read isFirstCheckpoint: boolean,
	--- Optional status message shown when an Intercept handler cancels activation.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerReachCheckpointIntercept) -> (),
}

--- Player.ReachCheckpoint as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerReachCheckpointGuard = {
	--- The player reaching the checkpoint.
	read player: Player,
	--- The checkpoint brick.
	read brick: Brick,
	--- True when this differs from the player's current checkpoint.
	read isNewCheckpoint: boolean,
	--- True when the player has no checkpoint set yet.
	read isFirstCheckpoint: boolean,
	--- Optional status message shown when an Intercept handler cancels activation.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerReachCheckpointGuard) -> (),
}

--- A player reached a goal point brick. Cancelling prevents activating the goal and
--- winning the round.
export type PlayerReachGoalPointEvent = {
	--- The player reaching the goal point.
	read player: Player,
	--- The goal point brick.
	read brick: Brick,
	--- Optional status message shown when an Intercept handler cancels activation.
	read reason: string,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Player.ReachGoalPoint:Where.
export type PlayerReachGoalPointFilter = {
	player: string?,
}

--- Player.ReachGoalPoint as an Intercept handler receives it. It is valid only while the handler runs.
export type PlayerReachGoalPointIntercept = {
	--- The player reaching the goal point.
	read player: Player,
	--- The goal point brick.
	read brick: Brick,
	--- Optional status message shown when an Intercept handler cancels activation.
	reason: string,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerReachGoalPointIntercept) -> (),
}

--- Player.ReachGoalPoint as a guard receives it: read-only, and valid only while the handler runs.
export type PlayerReachGoalPointGuard = {
	--- The player reaching the goal point.
	read player: Player,
	--- The goal point brick.
	read brick: Brick,
	--- Optional status message shown when an Intercept handler cancels activation.
	read reason: string,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: PlayerReachGoalPointGuard) -> (),
}

--- A player's team membership changed.
export type PlayerTeamChangedEvent = {
	--- The player whose team changed. May be dead when team is nil.
	read player: Player,
	--- The player's account id.
	read userId: UserId,
	--- The player's display name.
	read displayName: string,
	--- The team the player is on now, or nil when they left the server.
	read team: Team?,
	--- The team the player was on, or nil when they just joined the server.
	read fromTeam: Team?,
}

--- A projectile bounced off a surface on the server.
export type ProjectileBouncedEvent<T = Projectile> = {
	--- The projectile that bounced.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- The entity bounced off, or nil.
	read hitEntity: Entity?,
	--- The brick bounced off, or nil.
	read hitBrick: Brick?,
	--- World-space bounce location.
	read location: Vector3,
	--- Surface normal at bounce.
	read normal: Vector3,
	--- Projectile velocity at impact before the bounce.
	read impactVelocity: Vector3,
}

--- Filter table passed to Projectile.Bounced:Where.
export type ProjectileBouncedFilter = {
	projectileType: (string | ProjectileType)?,
	weaponType: (string | WeaponType)?,
}

--- A server-simulated projectile is about to apply direct hit damage. Player-fired
--- weapon hits arrive in Weapon.Hit instead.
export type ProjectileHitEvent<T = Projectile> = {
	--- The projectile that landed the hit.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized impact direction.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	read damage: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Projectile.Hit:Where.
export type ProjectileHitFilter = {
	projectileType: (string | ProjectileType)?,
	weaponType: (string | WeaponType)?,
	damageType: (string | DamageType)?,
}

--- Projectile.Hit as an Intercept handler receives it. It is valid only while the handler runs.
export type ProjectileHitIntercept<T = Projectile> = {
	--- The projectile that landed the hit.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized impact direction.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	damage: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ProjectileHitIntercept<T>) -> (),
}

--- Projectile.Hit as a guard receives it: read-only, and valid only while the handler runs.
export type ProjectileHitGuard<T = Projectile> = {
	--- The projectile that landed the hit.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized impact direction.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	read damage: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: ProjectileHitGuard<T>) -> (),
}

--- A projectile spawned on the server.
export type ProjectileSpawnedEvent<T = Projectile> = {
	--- The spawned projectile.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- World-space spawn location.
	read location: Vector3,
	--- Initial world-space velocity.
	read velocity: Vector3,
}

--- Filter table passed to Projectile.Spawned:Where.
export type ProjectileSpawnedFilter = {
	projectileType: (string | ProjectileType)?,
	weaponType: (string | WeaponType)?,
}

--- A projectile stopped (impacted or exploded on direct hit) on the server.
export type ProjectileStoppedEvent<T = Projectile> = {
	--- The projectile that stopped.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- The entity hit, or nil.
	read hitEntity: Entity?,
	--- The brick hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Surface normal at impact.
	read normal: Vector3,
	--- Whether this stop was a direct hit on a damageable target.
	read directHit: boolean,
	--- Whether this stop was a headshot.
	read headshot: boolean,
}

--- Filter table passed to Projectile.Stopped:Where.
export type ProjectileStoppedFilter = {
	projectileType: (string | ProjectileType)?,
	weaponType: (string | WeaponType)?,
}

--- A projectile expired at the end of its lifetime on the server.
export type ProjectileTimedOutEvent<T = Projectile> = {
	--- The projectile that timed out.
	read projectile: T,
	--- The projectile's type.
	read projectileType: ProjectileType,
	--- The weapon type that fired the projectile, or nil.
	read weaponType: WeaponType?,
	--- The weapon instance that fired the projectile, or nil.
	read weapon: Weapon?,
	--- The player who fired the projectile, or nil.
	read instigator: Player?,
	--- World-space location where the projectile expired.
	read location: Vector3,
}

--- Filter table passed to Projectile.TimedOut:Where.
export type ProjectileTimedOutFilter = {
	projectileType: (string | ProjectileType)?,
	weaponType: (string | WeaponType)?,
}

--- A weapon fired a shot or started a melee swing on the server.
export type WeaponFiredEvent<T = Weapon> = {
	--- The weapon instance that fired.
	read weapon: T,
	--- The weapon's type.
	read weaponType: WeaponType,
	--- The character wielding the weapon, or nil.
	read character: Character?,
	--- World-space shot origin.
	read start: Vector3,
	--- Normalized shot direction.
	read direction: Vector3,
}

--- Filter table passed to Weapon.Fired:Where.
export type WeaponFiredFilter = {
	weaponType: (string | WeaponType)?,
}

--- A weapon hit is about to apply damage on the server.
export type WeaponHitEvent<T = Weapon> = {
	--- The weapon that landed the hit.
	read weapon: T,
	--- The weapon's type.
	read weaponType: WeaponType,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots.
	read attackerPlayer: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized direction of the hit.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Whether this hit landed as a backstab.
	read backstab: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	read damage: number,
	--- Custom key-value notes written by Intercept handlers (for example, `"shield:absorbed"`), or `nil` if none were written.
	read notes: { [string]: any }?,
}

--- Filter table passed to Weapon.Hit:Where.
export type WeaponHitFilter = {
	weaponType: (string | WeaponType)?,
	damageType: (string | DamageType)?,
}

--- Weapon.Hit as an Intercept handler receives it. It is valid only while the handler runs.
export type WeaponHitIntercept<T = Weapon> = {
	--- The weapon that landed the hit.
	read weapon: T,
	--- The weapon's type.
	read weaponType: WeaponType,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots.
	read attackerPlayer: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized direction of the hit.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Whether this hit landed as a backstab.
	read backstab: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	damage: number,
	--- Notes for the handlers that observe, kept under keys of the package's own such as "shield:absorbed".
	read notes: { [string]: any },
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: WeaponHitIntercept<T>) -> (),
}

--- Weapon.Hit as a guard receives it: read-only, and valid only while the handler runs.
export type WeaponHitGuard<T = Weapon> = {
	--- The weapon that landed the hit.
	read weapon: T,
	--- The weapon's type.
	read weaponType: WeaponType,
	--- The damage type of this hit, or nil.
	read damageType: DamageType?,
	--- The attacking character, or nil.
	read attacker: Character?,
	--- The attacking player, or nil for bots.
	read attackerPlayer: Player?,
	--- The entity that was hit, or nil.
	read hitEntity: Entity?,
	--- The brick that was hit, or nil.
	read hitBrick: Brick?,
	--- World-space impact location.
	read location: Vector3,
	--- Normalized direction of the hit.
	read direction: Vector3,
	--- Whether this hit landed as a headshot.
	read headshot: boolean,
	--- Whether this hit landed as a backstab.
	read backstab: boolean,
	--- Damage to apply. Handlers in Intercept may modify this.
	read damage: number,
	--- Aborts the operation: skips remaining handlers, prevents the action from taking effect, and does not fire Observe.
	read Cancel: (self: WeaponHitGuard<T>) -> (),
}

--- A weapon entered a state containing a TriggerEvent behavior defined on its
--- WeaponStateMachine.
export type WeaponTriggeredEvent<T = Weapon> = {
	--- The weapon instance that triggered.
	read weapon: T,
	--- The weapon's type.
	read weaponType: WeaponType,
	--- The event name configured on the TriggerEvent behavior.
	read event: string,
	--- The character wielding the weapon, or nil.
	read character: Character?,
	--- World-space aim origin of the wielder.
	read aimOrigin: Vector3,
	--- Normalized aim direction of the wielder.
	read aimDirection: Vector3,
}

--- Filter table passed to Weapon.Triggered:Where.
export type WeaponTriggeredFilter = {
	weaponType: (string | WeaponType)?,
	event: string?,
}

--- The instance type of a GameRuleType. Narrows GameMode:AddRule, GameMode:FindRule, and GameMode:EffectiveRule.
export type RuleOf<T> = index<T, "__rule">

--- The instance type of an ItemType or WeaponType; narrows Character:GiveItem.
export type ItemOf<T> = index<T, "__item">

--- The instance type of a ProjectileType; narrows Projectile.Spawn.
export type ProjectileOf<T> = index<T, "__projectile">


--- A player on the server from joining until leaving. Survives death and respawn.
--- Owns transactions, undo history and brick ownership.
declare Player: {
	--- A player is saying something in chat to everyone. Commands and team chat are
	--- not raised here.
	read Chat: Operation<PlayerChatGuard, PlayerChatIntercept, PlayerChatEvent>,

	--- A player ran a /command in chat. Cancelling skips built-in command dispatch.
	read Command: FilteredOperation<PlayerCommandGuard, PlayerCommandIntercept, PlayerCommandEvent, PlayerCommandFilter>,

	--- A player is deleting a selection with the selector tool. Cancelling blocks
	--- deletion.
	read DeleteBricks: FilteredOperation<PlayerDeleteBricksGuard, PlayerDeleteBricksIntercept, PlayerDeleteBricksEvent, PlayerDeleteBricksFilter>,

	--- A player is hammering a brick with the hammer tool. Cancelling blocks
	--- deletion.
	read HammerBrick: FilteredOperation<PlayerHammerBrickGuard, PlayerHammerBrickIntercept, PlayerHammerBrickEvent, PlayerHammerBrickFilter>,

	--- A player joined the server. Their account data and team are set; their
	--- character is set or nil.
	read Joined: Notification<PlayerJoinedEvent>,

	--- A player left the server and is off their team.
	read Left: Notification<PlayerLeftEvent>,

	--- A player is placing bricks with the placer tool. Cancelling blocks
	--- placement.
	read PlaceBricks: FilteredOperation<PlayerPlaceBricksGuard, PlayerPlaceBricksIntercept, PlayerPlaceBricksEvent, PlayerPlaceBricksFilter>,

	--- A player is placing a prefab via transaction, the placer tool, or selector
	--- paste. Cancelling blocks placement.
	read PlacePrefab: FilteredOperation<PlayerPlacePrefabGuard, PlayerPlacePrefabIntercept, PlayerPlacePrefabEvent, PlayerPlacePrefabFilter>,

	--- A player is about to respawn. Cancelling holds the player in spectator
	--- instead of spawning a character.
	read PreRespawn: FilteredOperation<PlayerPreRespawnGuard, PlayerPreRespawnIntercept, PlayerPreRespawnEvent, PlayerPreRespawnFilter>,

	--- A player reached a checkpoint brick. Cancelling prevents setting the
	--- checkpoint.
	read ReachCheckpoint: FilteredOperation<PlayerReachCheckpointGuard, PlayerReachCheckpointIntercept, PlayerReachCheckpointEvent, PlayerReachCheckpointFilter>,

	--- A player reached a goal point brick. Cancelling prevents activating the goal
	--- and winning the round.
	read ReachGoalPoint: FilteredOperation<PlayerReachGoalPointGuard, PlayerReachGoalPointIntercept, PlayerReachGoalPointEvent, PlayerReachGoalPointFilter>,

	--- A player's team membership changed.
	read TeamChanged: Notification<PlayerTeamChangedEvent>,
}

--- Runtime gameplay API for querying and editing a world or bounded terrain with
--- TerrainEditor (separate from the terrain-generation Terrain API used in
--- world.luau and biomes/*.luau).
declare Terrain: {
	--- The world's main terrain, or nil on maps without one.
	read world: Terrain?,

	--- Returns every active terrain in the world, including bounded terrains.
	All: () -> {Terrain},

	--- Returns the terrain whose bounds contain `position`, or `nil` if none does.
	At: (position: Vector3) -> Terrain?,
}

--- An active AI behavior attached to a bot character. Provides movement, aiming,
--- and item input controls.
declare BotAI: {
	--- Raised when a BotAI attaches to a bot character (also replayed on script
	--- load/reload).
	read Attached: FilteredNotification<BotAIAttachedEvent, BotAIAttachedFilter>,

	--- Raised when a BotAI detaches because the bot died, despawned, or switched AI
	--- types.
	read Detached: FilteredNotification<BotAIDetachedEvent, BotAIDetachedFilter>,

	--- Raised when a character interacts with a bot running this AI.
	read Interacted: FilteredNotification<BotAIInteractedEvent, BotAIInteractedFilter>,

	--- Raised when a bot's MoveTo, MoveToCharacter, or MoveToRandom finishes.
	read MoveFinished: FilteredNotification<BotAIMoveFinishedEvent, BotAIMoveFinishedFilter>,

	--- Periodic staggered AI think step. Derived AIs may Intercept and Cancel to
	--- replace base logic.
	read Think: FilteredOperation<BotAIThinkGuard, BotAIThinkIntercept, BotAIThinkEvent, BotAIThinkFilter>,
}

--- A custom slash command defined by a content package.
declare ChatCommand: {
	--- A custom Content.ChatCommand was invoked with valid arguments and
	--- permissions.
	read Called: FilteredNotification<ChatCommandCalledEvent, ChatCommandCalledFilter>,
}

--- A component type that can be attached to bricks. Provides :Get, :Attach, port
--- constants, and per-type hooks for script components.
declare ComponentType: {
	--- Raised after a script component attaches to a brick (also replayed for
	--- existing components on script load/reload).
	read Attached: FilteredNotification<ComponentAttachedEvent, ComponentAttachedFilter>,

	--- Raised after a field on a script component changes.
	read Changed: FilteredNotification<ComponentChangedEvent, ComponentChangedFilter>,

	--- Raised when a brick carrying a damage-enabled script component takes damage.
	read Damage: FilteredNotification<ComponentDamageEvent, ComponentDamageFilter>,

	--- Raised after a script component detaches from a brick.
	read Detached: FilteredNotification<ComponentDetachedEvent, ComponentDetachedFilter>,

	--- Raised synchronously during wire execution before a script component's
	--- outputs propagate.
	read Execute: FilteredOperation<ComponentExecuteGuard, ComponentExecuteIntercept, ComponentExecuteEvent, ComponentExecuteFilter>,

	--- Raised when a character begins interacting with a brick carrying an
	--- interactable script component.
	read Interact: FilteredNotification<ComponentInteractEvent, ComponentInteractFilter>,

	--- Raised when a character releases interaction on a brick carrying an
	--- interactable script component.
	read InteractRelease: FilteredNotification<ComponentInteractReleaseEvent, ComponentInteractReleaseFilter>,

	--- Raised synchronously on load when a script component was saved with an older
	--- version than its current definition.
	read Migrate: FilteredOperation<ComponentMigrateGuard, ComponentMigrateIntercept, ComponentMigrateEvent, ComponentMigrateFilter>,

	--- Raised when a character begins touching a brick carrying a touch-enabled
	--- script component.
	read Touch: FilteredNotification<ComponentTouchEvent, ComponentTouchFilter>,

	--- Raised when a character stops touching a brick carrying a touch-enabled
	--- script component.
	read TouchEnd: FilteredNotification<ComponentTouchEndEvent, ComponentTouchEndFilter>,
}

--- Lookups for loaded content types and assets. Server-side only.
declare Content: {
	read Ambience: {
		--- Finds an ambient sound type by asset name, or nil for unknown names.
		Get: (id: string) -> AmbienceType?,

		--- Returns every loaded ambient sound type.
		All: () -> {AmbienceType},
	},

	read Audio: {
		--- Finds an audio track descriptor by asset name, or nil for unknown names.
		Get: (id: string) -> Audio?,

		--- Returns every loaded audio track descriptor.
		All: () -> {Audio},
	},

	read BotAI: {
		--- Finds a bot AI type by content id, or nil for unknown names.
		Get: (id: string) -> BotAIType?,

		--- Returns every active bot AI type.
		All: () -> {BotAIType},
	},

	read BrickAsset: {
		--- Finds a brick asset by name, or nil for unknown names.
		Get: (id: string) -> BrickAsset?,

		--- Returns every loaded brick asset.
		All: () -> {BrickAsset},
	},

	read ChatCommand: {
		--- Finds a chat command by content id, or nil for unknown names.
		Get: (id: string) -> ChatCommandType?,

		--- Returns every active chat command type.
		All: () -> {ChatCommandType},
	},

	read Component: {
		--- Finds a component type by script or content id, or nil for unknown
		--- names.
		Get: (id: string) -> ComponentType?,

		--- Returns every built-in and custom script component type.
		All: () -> {ComponentType},
	},

	read DamageType: {
		--- Finds a damage type by content id, or nil for unknown names.
		Get: (id: string) -> DamageType?,

		--- Returns every active damage type.
		All: () -> {DamageType},
	},

	read Entity: {
		--- Finds an entity type by name, or nil for unknown names.
		Get: (id: string) -> EntityType?,

		--- Returns every loaded entity type.
		All: () -> {EntityType},
	},

	read Explosion: {
		--- Finds an explosion type by content id, or nil for unknown names.
		Get: (id: string) -> ExplosionType?,

		--- Returns every active explosion type.
		All: () -> {ExplosionType},
	},

	read Font: {
		--- Finds a brick text font descriptor by asset name, or nil for unknown
		--- names.
		Get: (id: string) -> Font?,

		--- Returns every loaded brick text font descriptor.
		All: () -> {Font},
	},

	read GameRule: {
		--- Finds a game rule type by content id, or a built-in one by its name such
		--- as Rounds. Nil for unknown names.
		Get: (id: string) -> GameRuleType?,

		--- Returns every built-in and active content game rule type.
		All: () -> {GameRuleType},
	},

	read Item: {
		--- Finds an item or weapon type by content id, or nil for unknown names.
		Get: (id: string) -> ItemType?,

		--- Returns every active item and weapon type.
		All: () -> {ItemType},
	},

	read Music: {
		--- Finds a music track descriptor by asset name, or nil for unknown names.
		Get: (id: string) -> Music?,

		--- Returns every loaded music track descriptor.
		All: () -> {Music},
	},

	read OneShotAudio: {
		--- Finds a one-shot audio descriptor by asset name, or nil for unknown
		--- names.
		Get: (id: string) -> OneShotAudio?,

		--- Returns every loaded one-shot audio descriptor.
		All: () -> {OneShotAudio},
	},

	read Particle: {
		--- Finds a particle system descriptor by asset name, or nil for unknown
		--- names.
		Get: (id: string) -> Particle?,

		--- Returns every loaded particle system descriptor.
		All: () -> {Particle},
	},

	read Pickup: {
		--- Finds a pickup type by content id, or nil for unknown names.
		Get: (id: string) -> PickupType?,

		--- Returns every active pickup type.
		All: () -> {PickupType},
	},

	read Prefab: {
		--- Finds a prefab asset by content id (e.g.
		--- "base:prefabs/foliage/oak/oak_0" or "my_mod:prefabs/drill"), or nil.
		Get: (id: string) -> Prefab?,

		--- Returns every active content-defined prefab, sorted by content id.
		All: () -> {Prefab},
	},

	read Projectile: {
		--- Finds a projectile type by content id, or nil for unknown names.
		Get: (id: string) -> ProjectileType?,

		--- Returns every active projectile type.
		All: () -> {ProjectileType},
	},

	read Sound: {
		--- Finds a preloaded sound asset by content id, or nil for unknown names.
		Get: (id: string) -> Sound?,

		--- Returns every preloaded sound asset.
		All: () -> {Sound},
	},

	read SpaceTexture: {
		--- Finds a nebula or star field texture by asset name, or nil for unknown
		--- names.
		Get: (id: string) -> SpaceTexture?,

		--- Returns every loaded nebula and star field texture.
		All: () -> {SpaceTexture},
	},

	read Weapon: {
		--- Finds a weapon type by content id, or nil for unknown names.
		Get: (id: string) -> WeaponType?,

		--- Returns every active weapon type.
		All: () -> {WeaponType},
	},

	read WeaponResource: {
		--- Finds an ammo or weapon resource by content id, or nil for unknown
		--- names.
		Get: (id: string) -> WeaponResource?,

		--- Returns every active ammo and weapon resource.
		All: () -> {WeaponResource},
	},

	read WheelEngineAudio: {
		--- Finds a wheel engine audio descriptor by asset name, or nil for unknown
		--- names.
		Get: (id: string) -> WheelEngineAudio?,

		--- Returns every loaded wheel engine audio descriptor.
		All: () -> {WheelEngineAudio},
	},
}

--- Developer tooling. Exists only in developer builds; released builds have no
--- Developer global.
declare Developer: {
	--- Runs a console command in this world, as if typed into the console.
	Exec: (command: string) -> boolean,

	--- Whether this game's loading screen is up; always false on a dedicated
	--- server.
	LoadingScreenVisible: () -> boolean,

	--- Brick updates left to replicate: on a server what all clients are owed, on a
	--- client its server's last report (sent once a second).
	PendingBrickUpdates: () -> number,

	--- Returns whether a blast is still spreading, a search is still finding the
	--- bricks it cut off, or a severed part is still breaking up.
	IsDestroying: () -> boolean,

	--- Returns the number of debris pieces PhysX simulates on this machine.
	DebrisPhysicsBodies: () -> number,

	--- Returns the number of debris PhysX bodies awake after the last finished
	--- physics step.
	AwakeDebrisBodies: () -> number,

	--- Hides every dialog the first player has open, such as the notice of the
	--- warnings a world loaded with. Returns how many.
	CloseDialogs: () -> number,

	--- Presses an input action (a name from DefaultInput.ini, such as
	--- "ToggleBuilding") for the first player, as its key would on the next input
	--- tick.
	PressAction: (action: string) -> boolean,

	--- Selects tab Index of the topmost dialog's tab strip. False when it has none
	--- or that tab is disabled.
	SelectDialogTab: (index: number) -> boolean,

	--- Selects the rail tab named Name in every catalog of the topmost dialog.
	--- False when it has no catalog.
	SelectCatalogTab: (name: string) -> boolean,

	--- Opens the dialog class at ClassPath (/Game/....X_C) over whatever is open.
	--- False when it does not load or open.
	OpenDialog: (classPath: string) -> boolean,

	--- Clicks the Index'th shown widget at Path in the topmost dialog: a button,
	--- tab, check box, inventory slot, or list entry (selects it). Path is widget
	--- or class names joined by dots, each under the last, as in
	--- "PrefabContent.LoadButton". With no dialog open it starts at the HUD's
	--- widget.
	--- @param index Defaults to 0.
	ClickWidget: (path: string, index: number?) -> boolean,

	--- Drags the Index'th shown widget at Path onto the ToIndex'th at ToPath with
	--- the pointer, as a mouse would: press, move, release. False when either is
	--- not there. Both must have been on screen for a frame.
	DragWidget: (
		path: string,
		index: number,
		toPath: string,
		toIndex: number
	) -> boolean,

	--- Picks Option in the combo box at Path in the topmost dialog as a click
	--- would. False, logging its options, when it has no such option.
	SelectWidgetOption: (path: string, option: string) -> boolean,

	--- Types Text into the text box at Path in the topmost dialog and commits it as
	--- Enter would. False when there is no text box there.
	SetWidgetText: (path: string, text: string) -> boolean,

	--- Clicks the first player's inventory slot as the inventory screen does,
	--- predicted on a client. False without a player.
	ClickInventorySlot: (slot: number, secondary: boolean) -> boolean,

	--- The first player's character inventory as "slot:count:name" per stack, then
	--- "cursor:count:name", to compare a client's with its server's.
	DescribeInventory: () -> string,

	--- Sets a game user setting from text: calls UFUNCTION Set<Name> if there is
	--- one, else sets property <Name>. Takes effect on ApplyGameSettings.
	SetGameSetting: (name: string, value: string) -> boolean,

	--- Applies and saves the game user settings, as the settings dialog does.
	ApplyGameSettings: () -> (),

	--- Spawns one of every asset of a kind in a square grid from origin, spacing
	--- apart: Bricks, Entities, Pickups, Projectiles, or ArmedBots (a passive bot
	--- holding each weapon). Returns how many spawned.
	--- @param spacing Defaults to 100.0.
	SpawnAllAssets: (kind: string, origin: Vector3, spacing: number?) -> number,

	--- Equips item type index (0-based, sorted by name; tools are skipped, see
	--- EquipTool) on the first player's character. False past the last one.
	EquipItem: (index: number) -> boolean,

	--- Equips the first item type, as EquipItem orders them, whose class name or
	--- content ID contains Name.
	EquipItemNamed: (name: string) -> boolean,

	--- Presses or releases a weapon input (PrimaryFire, SecondaryFire, Reload,
	--- Inspect) on the first player's held weapon, as its key would.
	SetWeaponInput: (input: string, pressed: boolean) -> boolean,

	--- Presses or releases a key (LeftMouseButton, R, Gamepad_LeftTrigger...) on
	--- the first local player, through its input stack on the next frame. A mouse
	--- or keyboard press lasts one frame.
	InputKey: (key: string, pressed: boolean) -> boolean,

	--- Describes the first player's first weapon whose class name or content ID
	--- contains Name: held, pending inputs, input bindings, state and ammo. Empty
	--- if none.
	WeaponInputState: (name: string) -> string,

	--- Puts the first player's character in ghost flight (no gravity, no
	--- collision), or back to walking.
	SetFlying: (flying: boolean) -> boolean,

	--- Selects the first tool in the first player's tool loadout whose class name
	--- contains Name (Hammer, Selector, Painter...).
	EquipTool: (name: string) -> boolean,

	--- Puts brick asset AssetName in the first player's hand, so the placer shows
	--- its placement preview where they aim.
	HoldBrick: (assetName: string) -> boolean,

	--- Builds the first player's avatar from player part index (0-based, sorted by
	--- name) at its first free socket, plus the required parts. False past the last
	--- one.
	ApplyPlayerPart: (index: number) -> boolean,

	--- Spawns the explosion of the active content with this content ID
	--- (base:explosions/rocket), with the first local player as instigator. Child
	--- projectiles spawn only when spawnProjectiles is set. Returns false for
	--- unknown IDs.
	--- @param damageMultiplier Defaults to 1.0.
	--- @param spawnProjectiles Defaults to false.
	Explode: (
		explosionId: string,
		location: Vector3,
		normal: Vector3,
		scale: Vector3,
		damageMultiplier: number?,
		spawnProjectiles: boolean?
	) -> boolean,
}

--- The world-object base: grids, players, and physics entities. EntityId is the
--- persistent form of a weak reference.
declare Entity: {
	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- The world's environment settings. Each group is nil on maps without it.
--- Server-side only.
declare Environment: {
	--- Background ambient sound and world reverb settings, or nil on maps without
	--- an ambience environment.
	read ambience: AmbienceEnvironment?,

	--- Ground plate color, pattern, and visibility settings, or nil on maps without
	--- a ground environment.
	read ground: GroundEnvironment?,

	--- Sky, weather, and fog settings, or nil on maps without a sky environment.
	read sky: SkyEnvironment?,

	--- Space skybox, lighting, and gravity settings, or nil on maps without a space
	--- environment.
	read space: SpaceEnvironment?,

	--- Studio map indoor ceiling light controls, or nil on maps without a studio
	--- environment.
	read studio: StudioEnvironment?,

	--- Global water plane height and underwater appearance settings, or nil on maps
	--- without a water environment.
	read water: WaterEnvironment?,

	--- Resets every environment group in the world to its map default.
	Reset: () -> (),
}

--- Describes an explosion: its particle and sound effects, radial damage, and
--- optional spawned projectiles.
declare Explosion: {
	--- An explosion is about to detonate on the server.
	read Detonate: FilteredOperation<ExplosionDetonateGuard, ExplosionDetonateIntercept, ExplosionDetonateEvent, ExplosionDetonateFilter>,

	--- Spawns an explosion at Location on the server. Returns true if it detonated,
	--- or false if cancelled or invalid.
	--- @param normal Defaults to UpVector.
	--- @param instigator Defaults to nullptr.
	--- @param scale Defaults to 1.f.
	--- @param damageScale Defaults to 1.f.
	Spawn: (
		explosionType: ExplosionType,
		location: Vector3,
		normal: Vector3?,
		instigator: Player?,
		scale: number?,
		damageScale: number?
	) -> boolean,
}

--- The running game: its grids, players, entities, and world queries. Server-side
--- only.
declare Game: {
	--- The number of entries in the brick owner table.
	read brickOwnerCount: number,

	--- The number of live characters in the world, including both players and bots.
	read characterCount: number,

	--- The default permissions role.
	read defaultRole: Role?,

	--- The number of live entities in the world.
	read entityCount: number,

	--- The fixed global brick grid.
	read globalGrid: Grid?,

	--- The number of non-preview grids in the world.
	read gridCount: number,

	--- The server's configured player limit.
	read maxPlayers: number,

	--- The owner permissions role.
	read ownerRole: Role?,

	--- The number of players on the server.
	read playerCount: number,

	--- The server's configured description.
	read serverDescription: string,

	--- The server's configured name.
	read serverName: string,

	--- Seconds since the server started.
	read uptime: number,

	--- The world finished loading. Every saved brick and entity exists; the game
	--- mode has not started and no player has joined.
	read Loaded: Notification<GameLoadedEvent>,

	--- Returns the global grid, dynamic grids, and microchip grids. Preview grids
	--- are excluded.
	Grids: () -> {Grid},

	--- Returns every live entity in the world.
	Entities: () -> {Entity},

	--- Returns every player on the server, with or without a character.
	Players: () -> {Player},

	--- Finds an online player by username, display name, or user ID (exact, prefix,
	--- or substring, case-insensitive), or nil.
	FindPlayerByName: (name: string) -> Player?,

	--- Finds an online player by permanent account ID, or nil.
	FindPlayerByUserId: (userId: UserId) -> Player?,

	--- Finds an online player by brick owner table index, or nil.
	FindPlayerByOwnerId: (ownerId: OwnerId) -> Player?,

	--- Returns every permissions role from lowest to highest height.
	Roles: () -> {Role},

	--- Finds a permissions role by exact name, or nil.
	FindRole: (name: string) -> Role?,

	--- Grants Role to UserId, online or offline. Returns false for an invalid user
	--- ID or the default or owner role.
	GrantRole: (userId: UserId, role: Role) -> boolean,

	--- Revokes Role from UserId, online or offline. Returns false for an invalid
	--- user ID or the default or owner role.
	RevokeRole: (userId: UserId, role: Role) -> boolean,

	--- Returns every permissions role held by UserId, online or offline.
	UserRoles: (userId: UserId) -> {Role},

	--- Returns every character that is alive, including both players and bots.
	Characters: () -> {Character},

	--- Looks up a brick or entity owner table index, or nil when out of range.
	BrickOwner: (ownerId: OwnerId) -> BrickOwner?,

	--- Finds a brick owner entry (online or offline) by username, display name, or
	--- user ID (exact, prefix, or substring, case-insensitive), or nil.
	FindBrickOwnerByName: (name: string) -> BrickOwner?,

	--- Finds a brick owner entry (online or offline) by permanent account ID, or
	--- nil.
	FindBrickOwnerByUserId: (userId: UserId) -> BrickOwner?,

	--- Casts a ray against the world: bricks, entities, players, and the map.
	--- Targets filters hits. complex=false tests simplified physics shapes, so it
	--- skips bricks. Terrain only collides where it is already built.
	--- buildCollision=true builds it along the whole query and can hitch.
	--- @param maxDistance Defaults to 100000.0.
	--- @param channel Defaults to None.
	--- @param targets Defaults to All.
	--- @param complex Defaults to true.
	--- @param buildCollision Defaults to false.
	Raycast: (
		origin: Vector3,
		direction: Vector3,
		maxDistance: number?,
		channel: TraceChannel?,
		targets: TraceTarget?,
		complex: boolean?,
		buildCollision: boolean?
	) -> TraceHit?,

	--- Sweeps a sphere of radius along direction against the world, filtered like
	--- Raycast.
	--- @param maxDistance Defaults to 100000.0.
	--- @param channel Defaults to None.
	--- @param targets Defaults to All.
	--- @param complex Defaults to true.
	--- @param buildCollision Defaults to false.
	Sweep: (
		origin: Vector3,
		direction: Vector3,
		radius: number,
		maxDistance: number?,
		channel: TraceChannel?,
		targets: TraceTarget?,
		complex: boolean?,
		buildCollision: boolean?
	) -> TraceHit?,

	--- Returns every object touching an axis-aligned world-space box, filtered like
	--- Raycast.
	--- @param channel Defaults to None.
	--- @param targets Defaults to All.
	--- @param complex Defaults to true.
	--- @param buildCollision Defaults to false.
	OverlapBox: (
		center: Vector3,
		extent: Vector3,
		channel: TraceChannel?,
		targets: TraceTarget?,
		complex: boolean?,
		buildCollision: boolean?
	) -> {OverlapHit},

	--- Returns every object touching a world-space sphere, filtered like Raycast.
	--- @param channel Defaults to None.
	--- @param targets Defaults to All.
	--- @param complex Defaults to true.
	--- @param buildCollision Defaults to false.
	OverlapSphere: (
		center: Vector3,
		radius: number,
		channel: TraceChannel?,
		targets: TraceTarget?,
		complex: boolean?,
		buildCollision: boolean?
	) -> {OverlapHit},

	--- Spawns an entity immediately, bypassing trust and undo. Returns nil when
	--- spawning fails.
	--- @param frozen Defaults to false.
	--- @param ownerId Defaults to 0.
	SpawnEntity: (
		type: EntityType,
		transform: Transform,
		frozen: boolean?,
		ownerId: OwnerId?,
		colors: {ByteColor}?
	) -> Entity?,

	--- Spawns a bot character at Transform with AiType (defaults to
	--- base:bot_ai/default) and Team (defaults to unaffiliated). Returns nil if
	--- blocked by bot limits.
	--- @param aiType Defaults to nullptr.
	--- @param team Defaults to nullptr.
	SpawnBot: (transform: Transform, aiType: BotAIType?, team: Team?) -> Character?,
}

--- Reads and drives the active game mode's settings, teams, rounds and rules.
--- Server-side only.
declare GameMode: {
	--- The builder team that holds players in builder mode.
	read builderTeam: Team?,

	--- The active game mode's description.
	read description: string,

	--- True while a round transition is in progress or scheduled.
	read isRoundTransition: boolean,

	--- True while a round session is currently running.
	read isRunning: boolean,

	--- The active game mode's display name.
	read name: string,

	--- The current round number.
	read round: number,

	--- Seconds elapsed since the current round started, or 0 when not running.
	read roundElapsed: number,

	--- The unaffiliated ("no team") team.
	read unaffiliatedTeam: Team?,

	--- A round ended because the next round is starting or the game mode was reset.
	read RoundEnded: Notification<RoundEndedEvent>,

	--- A round outcome was decided (player win, team win, mixed win, or draw).
	read RoundResolved: Notification<RoundResolvedEvent>,

	--- A round started. Its number is set and everyone has been respawned.
	read RoundStarted: Notification<RoundStartedEvent>,

	--- The round's TimeLimit rule expired. Cancelling skips the rule's default
	--- round-end outcome.
	read TimeUp: Operation<GameModeTimeUpGuard, GameModeTimeUpIntercept, GameModeTimeUpEvent>,

	--- Returns the unaffiliated team followed by every custom team in display
	--- order.
	Teams: () -> {Team},

	--- Finds a team by name, or nil if none matches.
	Team: (name: string) -> Team?,

	--- Ends the current round and starts the next one, immediately or after the
	--- round delay.
	--- @param immediate Defaults to false.
	NextRound: (immediate: boolean?) -> (),

	--- Resets the game mode back to round 1.
	Reset: () -> (),

	--- Ends the current round with Player as the winner.
	WinPlayer: (player: Player) -> (),

	--- Ends the current round with Team as the winner.
	WinTeam: (team: Team) -> (),

	--- Ends the current round with multiple winning players. An empty list does
	--- nothing.
	WinPlayers: (players: {Player}) -> (),

	--- Ends the current round with multiple winning teams. An empty list does
	--- nothing.
	WinTeams: (teams: {Team}) -> (),

	--- Ends the current round as a draw.
	DrawRound: () -> (),

	--- Marks the current round as the final round of the match. The next round
	--- wraps to 1.
	MarkFinalRound: () -> (),

	--- Pins or unpins a player to their current team for the remainder of the
	--- round. Auto-sort skips them.
	AnchorPlayerToTeam: (player: Player, anchored: boolean) -> (),

	--- True when Player is anchored to their current team for this round.
	IsPlayerAnchored: (player: Player) -> boolean,

	--- Returns every mode-wide rule currently active on the game mode.
	Rules: () -> {GameRule},

	--- Finds the first active mode-wide rule matching RuleType, or nil. @typeparam
	--- T The game rule type.
	FindRule: <T>(ruleType: T & GameRuleType) -> RuleOf<T>?,

	--- Adds a mode-wide rule of RuleType and returns it, or nil if rejected.
	--- @typeparam T The game rule type.
	AddRule: <T>(ruleType: T & GameRuleType) -> RuleOf<T>?,

	--- Removes an active mode-wide rule from the game mode.
	RemoveRule: (rule: GameRule) -> (),
}

--- An active game mode, team, or character rule.
declare GameRule: {
	--- A game rule was added to the game mode, a team, or a character.
	read Added: FilteredNotification<GameRuleAddedEvent, GameRuleAddedFilter>,

	--- A game rule was removed from the game mode, a team, or a character.
	read Removed: FilteredNotification<GameRuleRemovedEvent, GameRuleRemovedFilter>,
}

--- An entity that contains bricks. Positions are grid space.
declare Grid: {
	--- Aggregate destruction event raised once per affected grid per destruction op
	--- on the server.
	read Destruction: FilteredNotification<GridDestructionEvent, GridDestructionFilter>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- An item held by a character.
declare Item: {
	--- A character put away an item.
	read Unwielded: FilteredNotification<ItemUnwieldedEvent, ItemUnwieldedFilter>,

	--- A character wielded an item.
	read Wielded: FilteredNotification<ItemWieldedEvent, ItemWieldedFilter>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- Server-side navigation queries for checking reachability, finding walkable
--- points, and solving paths across bricks and terrain.
declare Nav: {
	--- True when the navigation subsystem is enabled in this world.
	read enabled: boolean,

	--- Returns true when Start and Goal lie on mutually reachable built nav
	--- components (synchronous snapshot check).
	--- @param teamChannel Defaults to 0.
	IsReachable: (start: Vector3, goal: Vector3, teamChannel: number?) -> boolean,

	--- Picks a random reachable walkable point around Origin within [MinRadius,
	--- MaxRadius] in cm, or nil if none is built.
	--- @param teamChannel Defaults to 0.
	FindRandomPoint: (
		origin: Vector3,
		minRadius: number,
		maxRadius: number,
		teamChannel: number?
	) -> Vector3?,

	--- Submits an async path query from Start to Goal and returns a pollable
	--- NavQuery handle.
	RequestPath: (
		start: Vector3,
		goal: Vector3,
		options: NavQueryOptions?
	) -> NavQuery,
}

--- A physics-simulated mesh entity such as a ball or wheel.
declare PhysicsEntity: {
	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- A pickup placed in the world.
declare Pickup: {
	--- A character collected a pickup, either by touching it or via
	--- `pickup:Take(character)`.
	read Taken: FilteredNotification<PickupTakenEvent, PickupTakenFilter>,

	--- A character touched an enabled pickup. Cancelling prevents the pickup from
	--- being collected and skips `Observe` handlers.
	read Touch: FilteredOperation<PickupTouchGuard, PickupTouchIntercept, PickupTouchEvent, PickupTouchFilter>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- A projectile fired by a weapon or a projectile spawner.
declare Projectile: {
	--- A projectile bounced off a surface on the server.
	read Bounced: FilteredNotification<ProjectileBouncedEvent, ProjectileBouncedFilter>,

	--- A server-simulated projectile is about to apply direct hit damage.
	--- Player-fired weapon hits arrive in Weapon.Hit instead.
	read Hit: FilteredOperation<ProjectileHitGuard, ProjectileHitIntercept, ProjectileHitEvent, ProjectileHitFilter>,

	--- A projectile spawned on the server.
	read Spawned: FilteredNotification<ProjectileSpawnedEvent, ProjectileSpawnedFilter>,

	--- A projectile stopped (impacted or exploded on direct hit) on the server.
	read Stopped: FilteredNotification<ProjectileStoppedEvent, ProjectileStoppedFilter>,

	--- A projectile expired at the end of its lifetime on the server.
	read TimedOut: FilteredNotification<ProjectileTimedOutEvent, ProjectileTimedOutFilter>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,

	--- Spawns a projectile at `location` with initial `velocity` (in cm/s) and
	--- returns it, or `nil` if spawning fails. @typeparam T The projectile type.
	--- @param instigatorPlayer Defaults to nullptr.
	--- @param spawnScale Defaults to 1.f.
	--- @param damageScale Defaults to 1.f.
	Spawn: <T>(projectileType: T & ProjectileType, location: Vector3, velocity: Vector3, instigatorPlayer: Player?, spawnScale: number?, damageScale: number?) -> ProjectileOf<T>?,
}

--- A weapon held by a character.
declare Weapon: {
	--- A weapon fired a shot or started a melee swing on the server.
	read Fired: FilteredNotification<WeaponFiredEvent, WeaponFiredFilter>,

	--- A weapon hit is about to apply damage on the server.
	read Hit: FilteredOperation<WeaponHitGuard, WeaponHitIntercept, WeaponHitEvent, WeaponHitFilter>,

	--- A weapon entered a state containing a TriggerEvent behavior defined on its
	--- WeaponStateMachine.
	read Triggered: FilteredNotification<WeaponTriggeredEvent, WeaponTriggeredFilter>,

	--- A character put away an item.
	read Unwielded: Notification<ItemUnwieldedEvent>,

	--- A character wielded an item.
	read Wielded: Notification<ItemWieldedEvent>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- A player's or a bot's body in the world. It is replaced on respawn.
declare Character: {
	--- A character died. It has not respawned yet.
	read Died: Notification<CharacterDiedEvent>,

	--- A character is about to drop an item, placeable stack, or weapon resource.
	--- Cancelling keeps it in their inventory.
	read DropItem: FilteredOperation<CharacterDropItemGuard, CharacterDropItemIntercept, CharacterDropItemEvent, CharacterDropItemFilter>,

	--- A character is about to sit in a seat brick. Cancelling keeps the character
	--- out of the seat.
	read EnterSeat: FilteredOperation<CharacterEnterSeatGuard, CharacterEnterSeatIntercept, CharacterEnterSeatEvent, CharacterEnterSeatFilter>,

	--- A character exited a seat brick.
	read ExitSeat: FilteredNotification<CharacterExitSeatEvent, CharacterExitSeatFilter>,

	--- A living character is about to be healed. Handlers in Intercept may change
	--- amount or cancel.
	read Heal: Operation<CharacterHealGuard, CharacterHealIntercept, CharacterHealEvent>,

	--- Raised when a character attempts to interact with a brick or character on
	--- the server.
	read Interact: FilteredOperation<CharacterInteractGuard, CharacterInteractIntercept, CharacterInteractEvent, CharacterInteractFilter>,

	--- Raised on the target character when another character interacts with it on
	--- the server.
	read Interacted: FilteredNotification<CharacterInteractedEvent, CharacterInteractedFilter>,

	--- A character landed on a surface after falling or jumping.
	read Landed: Notification<CharacterLandedEvent>,

	--- A character entered the world: a player's after a spawn or respawn, or a
	--- bot's. It is possessed and has its starting inventory.
	read Spawned: Notification<CharacterSpawnedEvent>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,
}

--- Something a player dropped in the world, for anyone to pick up.
declare Drop: {
	--- A world drop was removed without being picked up (expired, evicted, cleared,
	--- taken back, or deleted).
	read Removed: FilteredNotification<DropRemovedEvent, DropRemovedFilter>,

	--- A world drop entered the world.
	read Spawned: FilteredNotification<DropSpawnedEvent, DropSpawnedFilter>,

	--- A character picked up part or all of a world drop.
	read Taken: FilteredNotification<DropTakenEvent, DropTakenFilter>,

	--- A character is about to pick up a world drop. Cancelling prevents the drop
	--- from being picked up and skips `Observe` handlers.
	read Touch: FilteredOperation<DropTouchGuard, DropTouchIntercept, DropTouchEvent, DropTouchFilter>,

	--- An entity is about to take damage.
	read Damage: FilteredOperation<EntityDamageGuard, EntityDamageIntercept, EntityDamageEvent, EntityDamageFilter>,

	--- Returns every active drop in the world.
	All: () -> {Drop},

	--- Removes every active drop in the world and returns how many were removed.
	Clear: () -> number,

	--- Spawns a dropped item at Location and returns it, or nil if spawning fails.
	--- @param velocity Defaults to ZeroVector.
	--- @param count Defaults to 1.
	--- @param dropper Defaults to nullptr.
	SpawnItem: (
		itemType: ItemType,
		location: Vector3,
		velocity: Vector3?,
		count: number?,
		dropper: Player?
	) -> Drop?,

	--- Spawns a dropped weapon resource at Location and returns it, or nil if
	--- spawning fails.
	--- @param velocity Defaults to ZeroVector.
	--- @param dropper Defaults to nullptr.
	SpawnResource: (
		resource: WeaponResource,
		amount: number,
		location: Vector3,
		velocity: Vector3?,
		dropper: Player?
	) -> Drop?,

	--- Spawns a dropped brick stack at Location and returns it, or nil if spawning
	--- fails.
	--- @param velocity Defaults to ZeroVector.
	--- @param count Defaults to 1.
	--- @param infinite Defaults to false.
	--- @param dropper Defaults to nullptr.
	SpawnBrick: (
		brickType: BrickType,
		location: Vector3,
		velocity: Vector3?,
		count: number?,
		infinite: boolean?,
		dropper: Player?
	) -> Drop?,

	--- Spawns a dropped entity stack at Location and returns it, or nil if spawning
	--- fails.
	--- @param velocity Defaults to ZeroVector.
	--- @param count Defaults to 1.
	--- @param infinite Defaults to false.
	--- @param dropper Defaults to nullptr.
	SpawnEntity: (
		entityType: EntityType,
		location: Vector3,
		velocity: Vector3?,
		count: number?,
		infinite: boolean?,
		dropper: Player?
	) -> Drop?,
}

--- Any value a wire can carry. Writes convert it to the destination's type.
export type WireValue = boolean | integer | number | string | Vector3 | Rotator | Quat | Color | ByteColor | Object | Brick | Component | AerodynamicForceApplication | AerodynamicSurfaceRole | Axis | BrickCollision | BrickMaterial | BrickProperty | CallableAbortReason | ClickDirection | ColorSpace | Direction | DisplayTextEasing | DisplayTextJustification | DragAxis | DropCause | DropRemoveReason | EasingDirection | EasingFunction | LightRayTracingVisibility | NavEdgeType | NavMoveStatus | NavPathStatus | Orientation | PawnCollisionChannel | PermissionState | PhysicsFrictionMode | PickupStacking | ProjectileSpawnLocation | ReverbEffect | RigidJointInterpMode | RoundEndResult | SeatAirStrafeControl | SeatCameraOrigin | SeatFlightInvertOverride | SeatMode | SweepCollisionChannel | TerrainEditorMode | TerrainPlateOffset | TerrainStepHeight | TerrainStyleField | TerrainWidth | TextFacing | TextMaterial | TextOutline | TextShading | TextTypeface | ThrusterForceApplication | TraceChannel | TraceTarget | VehicleFlightHandling | VehicleMassDistribution | WeaponClass | WeaponInput | WeaponOuterState | WireKind

--- An input port constant for component type T, accessed on its type object (e.g. Component.Button.enabled or Gate.MathAdd.inputA).
export type InputPort<T> = PortRef & { read __input: T }

--- An output port constant for component type T, accessed on its type object (e.g. Component.Button.pressed or Gate.MathAdd.output).
export type OutputPort<T> = PortRef & { read __output: T }

--- The type object of component type T: attaches and finds components of that type, and holds its port constants.
export type ComponentKind<T, In = InputPort<T>, Out = OutputPort<T>> = ComponentType & {
	--- Attaches a component of this type immediately, bypassing trust and undo. Returns the existing one when already attached, nil when refused.
	--- @param brick The brick to attach the component to.
	--- @return The new or already attached component, or nil when refused.
	read Attach: (self: ComponentType, brick: Brick) -> T?,

	--- Returns the component of this type attached to `brick`, or `nil` if not attached.
	--- @param brick The brick to inspect.
	--- @return The component, or nil when the brick has none of this type.
	read Get: (self: ComponentType, brick: Brick) -> T?,

	--- The field names of this type, including inherited ones.
	read fields: {string},

	--- The type's input port constants, inherited ones included.
	read inputs: {In},

	--- The type's output port constants, inherited ones included.
	read outputs: {Out},
}

--- A component attached to a brick. Falsy once detached.
declare extern type Component with
	--- Whether the component is still attached.
	read alive: boolean

	--- The brick the component is attached to.
	read brick: Brick

	--- Every wire entering one of this component's inputs; an input takes at most
	--- one.
	read inputWires: {Wire}

	--- Every wire leaving one of this component's outputs, and every link at its
	--- link ports leaving from this end.
	read outputWires: {Wire}

	--- The component's type object.
	read type: ComponentType

	--- Connects one of this component's outputs to an input of target. Returns
	--- false when the ports do not belong to the components, the wire exists, or it
	--- would form a cycle.
	function Connect(self, output: OutputPort<Component>, target: Component, input: InputPort<Component>): boolean

	--- Detaches the component immediately, bypassing trust and undo.
	function Delete(self): boolean

	--- Removes the wire from one of this component's outputs to an input of target.
	function Disconnect(self, output: OutputPort<Component>, target: Component, input: InputPort<Component>): boolean
end

--- Base for aerodynamic surfaces that apply lift, drag, and steering forces to a
--- vehicle.
declare extern type AerodynamicSurfaceBase extends Component with
	--- Whether this surface provides lift and steering.
	enabled: boolean

	--- Whether unwired vehicle engines can automatically control this surface.
	discoverable: boolean

	--- Automatic works for normal wings and tails.
	role: AerodynamicSurfaceRole

	--- How strongly this surface lifts the vehicle.
	liftCoefficient: number

	--- Multiplies this surface's lift without increasing its drag.
	liftMultiplier: number

	--- Stabilized uses the center of mass and steers only around control axes;
	--- LongitudinallyStabilized uses the surface's X-centered position with the
	--- same steering; AtSurface uses the surface.
	forceApplication: AerodynamicForceApplication

	--- How strongly the surface slows the vehicle as it moves through the air.
	dragCoefficient: number

	--- The steepest airflow angle that produces full lift.
	stallAngle: number

	--- How far the surface can redirect airflow in response to steering.
	maxDeflection: number

	--- Steering angle when no vehicle engine controls this surface or the control
	--- type is Fixed.
	deflection: number
end

--- Applies lift and drag in a direction set relative to the brick.
declare extern type AerodynamicSurface extends AerodynamicSurfaceBase with
	--- Brick-local axis treated as the forward direction for aerodynamic lift and
	--- drag.
	aerodynamicDirection: Direction
end

--- A vertical aerodynamic surface (fin or rudder) that stabilizes and steers yaw.
declare extern type AerodynamicSurfaceVertical extends AerodynamicSurfaceBase with
end

--- Stores an ordered list of values and provides an Array Var Ref for array gates.
declare extern type ArrayVar extends Component with
	--- The elements; assigning a list retypes the array to its first element.
	value: {WireValue}

	--- Reference to this array, for the array gates.
	read arrayVarRef: ArrayVar
end

--- Base for the asset reference gates.
declare extern type AssetReferenceBase extends Component with
	read value: Object?
end

--- Outputs the selected looping audio track.
declare extern type AudioReference extends AssetReferenceBase with
	asset: Audio?
end

--- Outputs the selected bot AI type as a reference. Connect it to a Bot Spawn or
--- Set Bot AI gate.
declare extern type BotAIReference extends AssetReferenceBase with
	asset: BotAIType?
end

--- Outputs the selected brick asset as a reference. Connect it to gates that choose
--- a brick type.
declare extern type BrickAssetReference extends AssetReferenceBase with
	asset: BrickAsset?
end

--- Outputs the selected entity type as a reference. Connect it to entity gates.
declare extern type EntityTypeReference extends AssetReferenceBase with
	asset: EntityType?
end

--- Outputs the selected font.
declare extern type FontReference extends AssetReferenceBase with
	asset: Font?
end

--- Outputs the selected item type as a reference. Connect it to inventory or
--- equipment gates.
declare extern type ItemReference extends AssetReferenceBase with
	asset: ItemType?
end

--- Outputs the selected music track as a reference. Connect it to Set Player Rule
--- Property for the Music rule.
declare extern type MusicReference extends AssetReferenceBase with
	asset: Music?
end

--- Outputs the selected one-shot sound.
declare extern type OneShotAudioReference extends AssetReferenceBase with
	asset: OneShotAudio?
end

--- Outputs the selected particle system.
declare extern type ParticleReference extends AssetReferenceBase with
	asset: Particle?
end

--- Outputs the selected pickup type as a reference.
declare extern type PickupReference extends AssetReferenceBase with
	asset: PickupType?
end

--- Outputs the selected projectile type as a reference.
declare extern type ProjectileReference extends AssetReferenceBase with
	asset: ProjectileType?
end

--- Outputs the selected ammo or weapon-resource type for player reserve and weapon
--- chamber gates.
declare extern type WeaponResourceReference extends AssetReferenceBase with
	asset: WeaponResource?
end

--- Outputs the selected wheel-engine sound profile.
declare extern type WheelEngineAudioReference extends AssetReferenceBase with
	asset: WheelEngineAudio?
end

--- Defines a box volume attached to a brick that detects occupants, applies wind or
--- water, or sets build/share rules.
declare extern type AttachedZone extends Component with
	--- Distance of the start of the zone from the brick.
	zoneStartDistance: number

	--- Distance of the end of the zone from the brick.
	zoneEndDistance: number

	--- Whether this zone is a building zone.
	isBuildingZone: boolean

	--- Whether this zone is loose (i.e. objects don't have to be fully inside)
	isLooseZone: boolean

	--- Whether this zone is share zone (i.e. bricks placed inside on the same grid
	--- and owned by the same owner are publicly editable)
	isShareZone: boolean

	--- Whether the zone is filled with swimmable water.
	water: boolean

	--- How much light scatters per cm in each RGB channel.
	waterScattering: Vector3

	--- How much color is taken away from light as it passes through water.
	waterAbsorption: Vector3

	--- How strong the fog effect is under the water surface.
	waterFogIntensity: number

	--- Color of underwater fog lit by the sun.
	waterFogScatteringColor: Color

	--- Ambient color of the underwater fog.
	waterFogAmbientColor: Color

	--- Strength of the scattering color underwater.
	waterFogScatteringScale: number

	--- Strength of the ambient color underwater.
	waterFogAmbientScale: number

	--- Whether the zone detects players on collision channel 1.
	detectPlayers: boolean

	--- Whether the zone detects players on collision channel 2.
	detectPlayers1: boolean

	--- Whether the zone detects players on collision channel 3.
	detectPlayers2: boolean

	--- Whether the zone detects players on collision channel 4.
	detectPlayers3: boolean

	--- Whether the zone detects entities (physics entities and dynamic brick
	--- grids).
	detectEntities: boolean

	--- Whether the zone detects weapon projectiles.
	detectProjectiles: boolean

	--- When set, only players and entities whose tag matches exactly are detected.
	--- Leave empty to detect everything.
	tagFilter: string

	--- Air speed along the zone brick's local up direction.
	zoneWindForce: number

	--- Whether at least one player is currently in the zone.
	read occupied: boolean

	--- Number of players currently in the zone.
	read occupantCount: integer
end

declare extern type AttachedZoneReferencer extends Component with
end

declare extern type CharacterZoneEventBase extends AttachedZoneReferencer with
	--- The character that triggered the event.
	read character: Character?

	--- When set, only players whose tag matches exactly trigger this event.
	tagFilter: string

	--- Enable detection of players in channel 1.
	collidesWithPlayer1: boolean

	--- Enable detection of players in channel 2.
	collidesWithPlayer2: boolean

	--- Enable detection of players in channel 3.
	collidesWithPlayer3: boolean

	--- Enable detection of players in channel 4.
	collidesWithPlayer4: boolean
end

--- Triggers when a character entered the zone.
declare extern type CharacterZoneEventEntered extends CharacterZoneEventBase with
end

--- Triggers when a character left the zone.
declare extern type CharacterZoneEventLeft extends CharacterZoneEventBase with
end

declare extern type EntityZoneEventBase extends AttachedZoneReferencer with
	--- The entity that triggered the event.
	read entity: Entity?

	--- When set, only entities whose tag matches exactly trigger this event.
	tagFilter: string
end

--- Triggers when a non-player entity entered the zone.
declare extern type EntityZoneEventEntered extends EntityZoneEventBase with
end

--- Triggers when a non-player entity left the zone.
declare extern type EntityZoneEventLeft extends EntityZoneEventBase with
end

declare extern type ProjectileZoneEventBase extends AttachedZoneReferencer with
	--- The projectile that triggered the event.
	read projectile: Projectile?

	--- The character belonging to the player who fired the projectile.
	read character: Character?

	--- Weapon item type.
	read weapon: Object?

	read weaponName: string
end

--- Triggers when a weapon projectile entered the zone.
declare extern type ProjectileZoneEventEntered extends ProjectileZoneEventBase with
end

--- Triggers when a weapon projectile left the zone.
declare extern type ProjectileZoneEventLeft extends ProjectileZoneEventBase with
end

declare extern type ZoneEventBase extends AttachedZoneReferencer with
	--- The brick that triggered the event; already deleted on Brick Removed.
	read brick: Brick?

	--- The character of the player who modified the brick.
	read character: Character?
end

--- Triggered by any brick change within the zone aside from deletion.
declare extern type ZoneEventBrickChanged extends ZoneEventBase with
end

--- Triggered when a brick is removed from the zone.
declare extern type ZoneEventBrickRemoved extends ZoneEventBase with
end

--- Makes a brick emit audio with adjustable settings.
declare extern type AudioEmitter extends Component with
	--- Whether the sound should be enabled.
	enabled: boolean

	--- Audio data.
	audioDescriptor: Audio?

	--- Volume multiplier.
	volumeMultiplier: number

	--- Pitch multiplier.
	pitchMultiplier: number

	--- Start time in source seconds for playback and loop cycles.
	startTime: number

	--- End time in source seconds for loop cycles (0 plays to the natural end).
	endTime: number

	--- Duration in seconds to fade in when playback starts.
	fadeInTime: number

	--- Duration in seconds to fade out when playback stops.
	fadeOutTime: number

	--- Distance within which the sound plays at full volume before fading out.
	innerRadius: number

	--- Distance beyond which the sound can no longer be heard.
	maxDistance: number

	--- Whether the sound is positioned in the world.
	spatialization: boolean

	--- Sounds below this angle are considered 'in focus'
	focusAzimuth: number

	--- Sounds above this angle are considered 'out of focus'
	nonFocusAzimuth: number

	--- The volume multiplier placed upon sounds that are out of focus.
	nonFocusVolumeAttenuation: number
end

--- Base for bitwise gates with two integer inputs.
declare extern type BitwiseBinaryBase extends Component with
	inputA: integer

	inputB: integer

	read output: integer
end

--- Keeps each bit that is 1 in both inputs. Example: 6 AND 3 outputs 2.
declare extern type BitwiseAND extends BitwiseBinaryBase with
end

--- Flips every bit of the bitwise AND. Example: 6 NAND 3 outputs -3.
declare extern type BitwiseNAND extends BitwiseBinaryBase with
end

--- Flips every bit of the bitwise OR. Example: 6 NOR 3 outputs -8.
declare extern type BitwiseNOR extends BitwiseBinaryBase with
end

--- Keeps each bit that is 1 in either input. Example: 6 OR 3 outputs 7.
declare extern type BitwiseOR extends BitwiseBinaryBase with
end

--- Moves Input A's signed 64-bit bit pattern left by Input B places and fills the
--- right with zeros. Example: 3 shifted left by 2 outputs 12. Shift amounts must be
--- from 0 to 63.
declare extern type BitwiseShiftLeft extends BitwiseBinaryBase with
end

--- Moves Input A's signed 64-bit bit pattern right by Input B places while
--- preserving its sign. Example: -8 shifted right by 1 outputs -4. Shift amounts
--- must be from 0 to 63.
declare extern type BitwiseShiftRight extends BitwiseBinaryBase with
end

--- Moves Input A's bit pattern right by Input B places and fills the left with
--- zeros. Shift amounts must be from 0 to 63.
declare extern type BitwiseShiftRightLogical extends BitwiseBinaryBase with
end

--- Keeps each bit that differs between the inputs. Example: 6 XOR 3 outputs 5.
declare extern type BitwiseXOR extends BitwiseBinaryBase with
end

--- Base for bitwise gates with one integer input.
declare extern type BitwiseUnaryBase extends Component with
	input: integer

	read output: integer
end

--- Counts the set bits in a signed 64-bit integer. Example: -1 outputs 64.
declare extern type BitwiseBitCount extends BitwiseUnaryBase with
end

--- Flips every bit in a signed 64-bit integer. Example: NOT of 5 outputs -6.
declare extern type BitwiseNOT extends BitwiseUnaryBase with
end

--- Spawns an AI bot on top of the brick and respawns it after `respawnTime` when it
--- dies.
declare extern type BotSpawn extends Component with
	--- How long we should wait before spawning a new bot after the current one
	--- dies.
	respawnTime: number

	--- How long we should wait before deleting corpses.
	corpseTimeout: number

	--- Accuracy of the bot when using guns
	gunSkill: number

	--- How much does the bot keep shooting.
	agression: number

	--- How often does the bot recalculate targets.
	reactionTime: number

	--- Random offset in studs applied to movement logic.
	movementRandomness: number

	--- Multiplier for the walking speed of the bot
	runSpeed: number

	--- Multiplies the amount of health of the bot
	healthMultiplier: number

	--- How often does the bot jump
	jumpyness: number

	--- How often the bot refreshes movement.
	movementAmount: number

	--- How much does the bot move around while in combat.
	attackMovementAmount: number

	--- Maximum distance in studs to pick targets. 0 disables targeting.
	aggroRange: number

	--- Multiplies the damage the bot's weapon deals.
	attackDamageMultiplier: number

	canJump: boolean

	--- Enables 360 degree vision cone
	backVision: boolean

	--- Require line of sight to attack someone.
	visionRaycasting: boolean

	canTargetPlayers: boolean

	canTargetBots: boolean

	activeBot: boolean

	spawnEnable: boolean

	deleteBot: boolean

	moveTarget: Vector3

	botName: string

	--- Uniform scale applied to the bot at spawn. 1 is normal size.
	botScale: number

	--- Allows clicking the bot to trigger OnInteracted, BotAI hooks, and this
	--- spawner brick's interact components.
	interactable: boolean

	--- Shows the interact prompt at the bot's head when close by in third person.
	nearbyInteractable: boolean

	--- Character that last interacted with the spawned bot.
	read interactingCharacter: Character?

	--- Shows the bot's name over its head like a player's.
	showNametag: boolean

	--- Distance to the current movement goal
	read distanceToTarget: number

	--- Character this bot is trying to attack
	read focusCharacter: Character?

	--- Collision channel the bot's character uses, matching the ruleset's team
	--- channels.
	teamCollisionChannel: PawnCollisionChannel

	--- Whether a bot should collide with characters using channel 1.
	teamCollision: boolean

	--- Whether a bot should collide with characters using channel 2.
	teamCollision1: boolean

	--- Whether a bot should collide with characters using channel 3.
	teamCollision2: boolean

	--- Whether a bot should collide with characters using channel 4.
	teamCollision3: boolean

	botWeapon: ItemType?

	--- AI behavior used by spawned bots. Empty disables AI behavior.
	botAI: BotAIType?

	--- Reference to the spawned bot
	read spawnedCharacter: Character?
end

--- Routes an execution pulse through the true or false output based on a condition.
declare extern type Branch extends Component with
	cond: boolean

	function Exec(self): ()
end

--- Changes the visibility, collision, or color of its owner brick via wire inputs.
declare extern type BrickPropertyChanger extends Component with
	--- Whether the brick is visible.
	visibility: boolean

	--- Turns all collision channels on or off.
	collisionEnabled: boolean

	--- Enable collision with players in channel 1.
	collidesWithPlayer1: boolean

	--- Enable collision with players in channel 2.
	collidesWithPlayer2: boolean

	--- Enable collision with players in channel 3.
	collidesWithPlayer3: boolean

	--- Enable collision with players in channel 4.
	collidesWithPlayer4: boolean

	--- Enable collision with weapons and projectiles.
	collidesWithWeapons: boolean

	--- Enable collision with interaction raycasts.
	collidesWithInteraction: boolean

	--- Enable collision with physics objects.
	collidesWithPhysics: boolean

	color: ByteColor

	--- Material alpha to apply to the brick, from 0 to 255.
	materialAlpha: number

	--- Brick material
	material: BrickMaterial
end

--- Pulse extender that delays the propagation of a value based on whether it
--- evaluates to zero or non-zero.
declare extern type BufferBase extends Component with
	--- Current input value.
	input: WireValue

	--- Current output value.
	read output: WireValue
end

--- Delays Input by Seconds To Wait before Output; a new value during the wait
--- replaces the pending one without restarting the delay.
declare extern type BufferSeconds extends BufferBase with
	--- Seconds to wait before pushing the input value to output.
	secondsToWait: number

	--- Alternative seconds to wait when the incoming value is zero. Set to -1 to
	--- disable this feature.
	zeroSecondsToWait: number
end

--- Delays Input by Ticks To Wait before Output; a new value during the wait
--- replaces the pending one without restarting the delay.
declare extern type BufferTicks extends BufferBase with
	--- Ticks to wait before pushing the input value to output.
	ticksToWait: number

	--- Alternative ticks to wait when the incoming value is zero. Set to -1 to
	--- disable this feature.
	zeroTicksToWait: number
end

--- Outputs whether a player is holding interaction on the brick.
declare extern type Button extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	--- Whether the button is held.
	read held: boolean

	--- Number of people currently holding this button.
	read pressCount: integer

	--- Character that just interacted with this brick.
	read character: Character?

	pressSound: OneShotAudio?

	releaseSound: OneShotAudio?
end

--- Animated button variant. Outputs whether a player is holding interaction on the
--- brick and swaps its brick model while pressed.
declare extern type AnimatedButton extends Button with
end

--- Starts each iteration of the containing For Loop board.
declare extern type CallableEntryCountFor extends Component with
	read index: integer
end

--- Starts each iteration of the containing For Each Array board with the element's
--- index and value.
declare extern type CallableEntryForEachArray extends Component with
	read index: integer

	read value: WireValue
end

--- Starts each iteration of the containing For Each Map board with the entry's key
--- and value.
declare extern type CallableEntryForEachMap extends Component with
	read index: integer

	read key: WireValue

	read value: WireValue
end

--- Starts each run of the containing Function Definition board.
declare extern type CallableEntryFunction extends Component with
end

--- Outputs a brief boolean pulse whenever the input value changes.
declare extern type ChangeDetector extends Component with
	input: WireValue

	read pulseOnChange: boolean
end

--- Fires an execution output whenever the input value changes.
declare extern type ChangeDetectorExec extends Component with
	input: WireValue
end

--- Sets a player's respawn checkpoint when interacted with.
declare extern type CheckPoint extends Component with
	rotatePlayerGravityOnSpawn: boolean
end

--- Emits an execution pulse continuously at a configurable interval.
declare extern type Clock extends Component with
	--- Whether the clock is running. Restarts the interval on the rising edge.
	enabled: boolean

	--- Currently output pulse value.
	pulseOn: boolean

	--- How long the pulse signal stays on.
	onTimeSeconds: number

	--- How long the pulse signal stays off.
	offTimeSeconds: number

	--- Seconds between each execution pulse.
	intervalSeconds: number
end

--- Blends Color A into Color B in a selected color space.
declare extern type ColorBlend extends Component with
	colorA: Color

	colorB: Color

	--- Interpolation from Color A (0) to Color B (1).
	alpha: number

	--- Color space the blend is computed in. Inspector-only.
	blendSpace: ColorSpace

	--- Clamp Blend to 0..1.
	clampAlpha: boolean

	read output: Color
end

--- Converts channel values between Linear, sRGB, OkLab, and HSV color spaces.
declare extern type ColorConvert extends Component with
	input: Color

	--- How the input channels are interpreted. Inspector-only.
	fromSpace: ColorSpace

	--- How the output channels are encoded. Inspector-only.
	toSpace: ColorSpace

	read output: Color
end

--- Formats a linear color as an uppercase sRGB hex code. Adds alpha when
--- translucent.
declare extern type ColorToHex extends Component with
	input: Color

	read hex: string
end

--- Base for a comparison gate.
declare extern type CompareBase extends Component with
	inputA: WireValue

	inputB: WireValue

	read output: boolean
end

--- Reports whether Input A and Input B are exactly the same. Supports booleans,
--- numbers, object references, vectors, text, colors, quaternions, and rotators.
declare extern type CompareEqual extends CompareBase with
end

--- Reports whether Input A is larger than Input B.
declare extern type CompareGreater extends CompareBase with
end

--- Reports whether Input A is larger than or equal to Input B.
declare extern type CompareGreaterOrEqual extends CompareBase with
end

--- Reports whether Input A is smaller than Input B. Accepts integers and decimals
--- only.
declare extern type CompareLess extends CompareBase with
end

--- Reports whether Input A is smaller than or equal to Input B. Accepts integers
--- and decimals only.
declare extern type CompareLessOrEqual extends CompareBase with
end

--- Reports whether Input A and Input B are different. Accepts booleans, numbers,
--- object references, vectors, text, colors, quaternions, and rotators.
declare extern type CompareNotEqual extends CompareBase with
end

--- Fires On Changed on the update after the connected array or map changes.
declare extern type ContainerChangeDetector extends Component with
	containerRef: (ArrayVar | MapVar)?
end

--- Changes a value to the output type selected in the gate settings whenever an
--- automatic conversion is available.
declare extern type Convert extends Component with
	input: WireValue

	read output: WireValue

	--- Type to convert the Input wire to.
	targetType: WireValue
end

--- Increase advances Output through 0..Count-1 and wraps; Decrease moves the other
--- way. Count 0 counts up indefinitely.
declare extern type Cycle extends Component with
	count: integer

	--- Holds the counter at 0 while set.
	reset: boolean

	read output: integer

	--- Current index, saved with the gate; editable but not a wire input.
	value: integer

	function Exec(self): ()

	function ExecDown(self): ()
end

--- Damages a player when they collide with this brick.
declare extern type Damage extends Component with
	--- Amount of damage dealt to a player when they touch this brick. A player has
	--- 100 health by default.
	damage: number

	--- Seconds between repeat hits while standing on the brick; 0 = one hit per
	--- touch.
	repeatDelay: number

	--- If this is set to anything, a player will see that message upon touching the
	--- brick.
	message: string

	--- If this is set to anything, the string it is set to will be printed to the
	--- console.
	consoleTag: string
end

--- Critically-damped follower: drives Value toward Target over SmoothTime.
declare extern type Dampen extends Component with
	--- Value to follow.
	target: WireValue

	--- Current followed value (output).
	read value: WireValue

	--- Approximate time to converge on the target.
	smoothTime: number
end

--- Returns the seconds elapsed during the latest world frame.
declare extern type DeltaTime extends Component with
	read deltaTime: number
end

--- Creates a quaternion facing along a direction.
declare extern type DirectionToRotation extends Component with
	direction: Vector3

	read output: Quat
end

--- Freezes the mouse look of a player holding interaction on the brick and outputs
--- their mouse movement.
declare extern type Draggable extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	--- Which mouse movement Movement reports: up and down, left and right, or both.
	dragAxis: DragAxis

	--- Mouse movement this tick along `dragAxis`, in mouse look units; 0 when the
	--- mouse is still or the brick isn't held.
	read movement: number

	--- Whether a player is holding the brick.
	read held: boolean

	--- The character holding the brick, if any.
	read holdingCharacter: Character?

	--- Mouse movement to the right this tick.
	read movementX: number

	--- Mouse movement away from the player this tick, in mouse look units.
	read movementY: number
end

--- Outputs a brief boolean pulse when a number rises or falls.
declare extern type EdgeDetector extends Component with
	input: number

	read pulseOnRisingEdge: boolean

	read pulseOnFallingEdge: boolean
end

--- Fires a rising or falling execution output when a number increases or decreases.
declare extern type EdgeDetectorExec extends Component with
	input: number
end

--- Returns the integer for an enum value.
declare extern type EnumToInteger extends Component with
	input: WireValue

	read output: WireValue
end

--- Registers a custom slash command. Pulses with the caller and raw arguments when
--- used.
declare extern type EventChatCommand extends Component with
	--- The chat command name without the / prefix. Lowercase letters and digits
	--- only.
	commandName: string

	--- Description shown when the player types /help.
	helpText: string

	read playerState: Player?

	--- The raw argument string passed after the command name.
	read arguments: string
end

--- Pulses when a matching Send Personal Custom Event gate owned by the same player
--- fires.
declare extern type EventCustom extends Component with
	--- Selects a matching custom event sender.
	eventName: string

	--- Scopes this event to the brick grid that owns this gate.
	isObjectEvent: boolean

	read dataOut1: WireValue

	read dataOut2: WireValue

	read dataOut3: WireValue

	read dataOut4: WireValue

	read dataOut5: WireValue

	read dataOut6: WireValue

	read dataOut7: WireValue

	read dataOut8: WireValue
end

--- Pulses when a matching Send Global Custom Event gate fires regardless of brick
--- ownership.
declare extern type EventCustomGlobal extends EventCustom with
end

declare extern type EventGamemodeBase extends Component with
end

declare extern type EventGamemodeCharacterBase extends EventGamemodeBase with
	read character: Character?
end

--- Pulses when a player takes damage and outputs the victim, attacker, weapon, and
--- damage amount.
declare extern type EventGamemodeCharacterDamaged extends EventGamemodeCharacterBase with
	read attacker: Character?

	--- Weapon item type. Compare with an Item Reference gate's output using Equal.
	read attackerWeapon: Object?

	read attackerWeaponName: string

	read damage: number
end

--- Pulses when a player dies and outputs the victim, killer, and killer's weapon.
declare extern type EventGamemodeCharacterDied extends EventGamemodeCharacterBase with
	read killer: Character?

	--- Weapon item type. Compare with an Item Reference gate's output using Equal.
	read killerWeapon: Object?

	read killerWeaponName: string
end

--- Pulses for each trajectory and each melee swing. Outputs the shooter, weapon,
--- start point, and direction.
declare extern type EventGamemodeCharacterFiredWeapon extends EventGamemodeCharacterBase with
	--- Weapon item type. Compare with an Item Reference gate's output using Equal.
	read weapon: Object?

	read weaponName: string

	--- World-space point where the trajectory started.
	read start: Vector3

	--- Normalized world-space direction of the trajectory.
	read direction: Vector3
end

--- Pulses whenever a player's character spawns or respawns and outputs that
--- character.
declare extern type EventGamemodeCharacterSpawned extends EventGamemodeCharacterBase with
end

declare extern type EventGamemodeControllerBase extends EventGamemodeBase with
	--- Captured when the event fires. Stays valid in Left events after the player
	--- is gone.
	read userId: UserId

	read userName: string
end

--- Pulses when a user joins and outputs their player reference, user ID, and user
--- name.
declare extern type EventGamemodeControllerJoined extends EventGamemodeControllerBase with
end

--- Pulses when a user leaves and outputs their user ID and user name.
declare extern type EventGamemodeControllerLeft extends EventGamemodeControllerBase with
end

declare extern type EventGamemodeControllerTeamBase extends EventGamemodeBase with
	--- Empty in a Left Team event fired by the user leaving the server.
	read playerState: Player?

	read team: Team?

	read userId: UserId

	read userName: string
end

--- Pulses when a user joins a team and outputs the team, their persistent player
--- reference, user ID, and user name.
declare extern type EventGamemodeControllerJoinedTeam extends EventGamemodeControllerTeamBase with
end

--- Pulses when a user leaves a team and outputs the team, their player reference
--- (empty if they left the server), user ID, and user name.
declare extern type EventGamemodeControllerLeftTeam extends EventGamemodeControllerTeamBase with
end

declare extern type EventGamemodeRoundBase extends EventGamemodeBase with
	read roundNumber: number
end

--- Pulses when a game mode round ends and outputs its round number.
declare extern type EventGamemodeRoundEnd extends EventGamemodeRoundBase with
end

--- Pulses when a game mode round begins and outputs its round number.
declare extern type EventGamemodeRoundStart extends EventGamemodeRoundBase with
end

--- Pulses once when this gate is placed or loaded with a world or prefab.
declare extern type EventLoaded extends Component with
end

--- Makes non-interactable bricks on this gate's movable grid clickable and stays
--- held while a player uses one. Inside a microchip it affects the outer entity
--- grid; individual brick interactions still override it.
declare extern type EventWholeGridInteracted extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	--- Whether any player is holding interaction on this gate's grid.
	read held: boolean

	--- Character that started holding interaction on the brick grid.
	read character: Character?
end

--- Pulses when a brick on this gate's movable grid without its own Target component
--- is hit. Inside a microchip it affects the outer entity grid, not the microchip's
--- internal bricks.
declare extern type EventWholeGridTargeted extends Component with
	--- Damage dealt to the targeted brick.
	read damage: number

	--- Character that hit the targeted brick.
	read characterThatJustHit: Character?

	--- Weapon class that hit the targeted brick.
	read weaponThatJustHit: Object?

	--- Custom display name of the weapon that hit the targeted brick.
	read weaponNameThatJustHit: string
end

--- Base for gates that run when their Exec input is pulsed.
declare extern type ExecBase extends Component with
	function Exec(self): ()
end

--- Base of the array gates, which act on the Array Var connected to Array Var Ref.
declare extern type ArrayVarBase extends ExecBase with
	arrayVarRef: ArrayVar?
end

--- Adds every element from Source to the end of the connected destination array.
declare extern type ArrayVarAppend extends ArrayVarBase with
	sourceRef: ArrayVar?
end

--- Outputs the average of every value in the connected numeric or vector array. Is
--- Empty reports when there are no values and Value is its default.
declare extern type ArrayVarAverage extends ArrayVarBase with
	read value: WireValue

	read isEmpty: boolean
end

--- Removes every element from the connected array.
declare extern type ArrayVarClear extends ArrayVarBase with
end

--- Replaces the destination array with all elements from Source.
declare extern type ArrayVarCopyFrom extends ArrayVarBase with
	sourceRef: ArrayVar?
end

--- Replaces every existing element in the connected array with Value.
declare extern type ArrayVarFill extends ArrayVarBase with
	value: WireValue
end

--- Searches the connected array for the first element equal to Value. Found reports
--- success and Index identifies the matching slot.
declare extern type ArrayVarFind extends ArrayVarBase with
	value: WireValue

	read index: integer

	read found: boolean
end

--- Outputs the element at Index. Indices start at 0. Out Of Bounds reports an
--- invalid index, and Value is its default then.
declare extern type ArrayVarGet extends ArrayVarBase with
	index: integer

	read value: WireValue

	read outOfBounds: boolean
end

--- Outputs how many elements are currently stored in the connected array. Valid
--- indices are 0 to Length minus 1.
declare extern type ArrayVarGetLength extends ArrayVarBase with
	read length: integer
end

--- Inserts Value at Index and shifts later elements up. Using Length appends. Out
--- Of Bounds reports a failed insert.
declare extern type ArrayVarInsert extends ArrayVarBase with
	value: WireValue

	index: integer

	read outOfBounds: boolean
end

--- Joins the connected array into one string using Separator.
declare extern type ArrayVarJoin extends ArrayVarBase with
	separator: string

	read output: string
end

--- Outputs the highest value in the connected array. Is Empty reports when there is
--- no result and Value is its default.
declare extern type ArrayVarMax extends ArrayVarBase with
	read value: WireValue

	read isEmpty: boolean
end

--- Outputs the lowest value in the connected array. Is Empty reports when there is
--- no result and Value is its default.
declare extern type ArrayVarMin extends ArrayVarBase with
	read value: WireValue

	read isEmpty: boolean
end

--- Removes and outputs the last element of the connected array. Is Empty reports
--- whether the array had no entries to remove; if so, Value is its default.
declare extern type ArrayVarPop extends ArrayVarBase with
	read value: WireValue

	read isEmpty: boolean
end

--- Adds Value to the end of the connected array.
declare extern type ArrayVarPush extends ArrayVarBase with
	value: WireValue
end

--- Removes the element at Index and shifts later elements down. Out Of Bounds
--- reports an invalid index.
declare extern type ArrayVarRemoveAtIndex extends ArrayVarBase with
	index: integer

	read outOfBounds: boolean
end

--- Sets the array size. Shrinking removes elements from the end; new elements start
--- as Value.
declare extern type ArrayVarResize extends ArrayVarBase with
	size: integer

	value: WireValue
end

--- Reverses the order of the elements in the connected array.
declare extern type ArrayVarReverse extends ArrayVarBase with
end

--- Replaces the existing element at Index with Value; an invalid index leaves the
--- array unchanged.
declare extern type ArrayVarSetAtIndex extends ArrayVarBase with
	value: WireValue

	index: integer
end

--- Randomly rearranges all elements in the connected array.
declare extern type ArrayVarShuffle extends ArrayVarBase with
end

--- Replaces the destination array with up to Count elements from Source beginning
--- at Start. Out Of Bounds reports an invalid Start or negative Count.
declare extern type ArrayVarSlice extends ArrayVarBase with
	sourceRef: ArrayVar?

	start: integer

	count: integer

	read outOfBounds: boolean
end

--- Sorts the connected array from lowest to highest, or highest to lowest when
--- Descending is enabled.
declare extern type ArrayVarSort extends ArrayVarBase with
	descending: boolean
end

--- Adds every value in the connected array and outputs the total.
declare extern type ArrayVarSum extends ArrayVarBase with
	read value: WireValue
end

--- Exchanges the elements at Index A and Index B. Out Of Bounds reports an invalid
--- index.
declare extern type ArrayVarSwap extends ArrayVarBase with
	indexA: integer

	indexB: integer

	read outOfBounds: boolean
end

--- Replaces a component array's contents with every component on a brick.
declare extern type BrickGetComponents extends ArrayVarBase with
	brick: Brick?
end

--- Replaces a brick array's contents with the bricks overlapping a box on a grid,
--- within the selector's size and count limits. Others' bricks are included only if
--- the gate's owner may detect others' entities.
declare extern type BrickGetInBox extends ArrayVarBase with
	grid: Entity?

	min: Vector3

	max: Vector3

	read count: integer

	read truncated: boolean
end

--- Replaces an object array variable with a reference to each connected player.
declare extern type GamemodeFillArrayFromPlayers extends ArrayVarBase with
	--- Also includes players in builder mode.
	includeBuilderMode: boolean
end

--- Replaces an object array variable with a reference to each player on the
--- supplied team.
declare extern type GamemodeFillArrayFromTeamMembers extends ArrayVarBase with
	team: Team?
end

--- Replaces an object-typed array variable's contents with the entities currently
--- inside the connected zone.
declare extern type ZoneGetEntities extends ArrayVarBase with
	--- When set, only entities whose tag matches exactly are added.
	tagFilter: string
end

--- Replaces an object-typed array variable's contents with the players currently
--- inside the connected zone.
declare extern type ZoneGetPlayers extends ArrayVarBase with
	--- When set, only players whose tag matches exactly are added.
	tagFilter: string
end

--- Sorts the key array and reorders up to seven companion arrays the same way;
--- Success requires matching lengths.
declare extern type ArrayVarSortMultiple extends ExecBase with
	arrayVarRef: ArrayVar?

	arrayVarRef2: ArrayVar?

	arrayVarRef3: ArrayVar?

	arrayVarRef4: ArrayVar?

	arrayVarRef5: ArrayVar?

	arrayVarRef6: ArrayVar?

	arrayVarRef7: ArrayVar?

	arrayVarRef8: ArrayVar?

	descending: boolean

	read success: boolean
end

--- Base of the gates that act on a referenced brick.
declare extern type BrickGateBase extends ExecBase with
	brick: Brick?
end

--- Base of the gates that change or delete a referenced brick. Exec Out fires on
--- success, Failed on failure.
declare extern type BrickEditGateBase extends BrickGateBase with
end

--- Deletes a brick after the current update if the gate's owner may build on it.
declare extern type BrickDelete extends BrickEditGateBase with
end

--- Moves a brick to a position on its own grid if it fits there and the gate's
--- owner may build on it.
declare extern type BrickSetLocalPosition extends BrickEditGateBase with
	position: Vector3
end

--- Moves and turns a brick on its own grid in one step if it fits there and the
--- gate's owner may build on it.
declare extern type BrickSetLocalPositionOrientation extends BrickEditGateBase with
	position: Vector3

	orientation: Orientation
end

--- Turns a brick to an orientation if it fits that way and the gate's owner may
--- build on it.
declare extern type BrickSetOrientation extends BrickEditGateBase with
	orientation: Orientation
end

--- Resizes a procedural brick and places it at a position on its own grid if it
--- fits and the gate's owner may build on it.
declare extern type BrickSetSize extends BrickEditGateBase with
	size: Vector3

	position: Vector3
end

--- Outputs the brick asset a brick was placed from.
declare extern type BrickGetAsset extends BrickGateBase with
	read brickAsset: BrickAsset?
end

--- Outputs the grid a brick is on. Inside a microchip, the grid its outermost
--- microchip brick is on.
declare extern type BrickGetGrid extends BrickGateBase with
	read grid: Grid?

	read outerGrid: Grid?
end

--- Outputs a brick's position on its own grid.
declare extern type BrickGetLocalPosition extends BrickGateBase with
	read position: Vector3
end

--- Outputs a brick's world-space location. Inside a microchip, the outermost
--- microchip brick's.
declare extern type BrickGetLocation extends BrickGateBase with
	read location: Vector3
end

--- Outputs a brick's world-space location and rotation. Inside a microchip, the
--- outermost microchip brick's.
declare extern type BrickGetLocationRotation extends BrickGateBase with
	read location: Vector3

	read rotation: Rotator
end

--- Outputs a brick's orientation on its own grid.
declare extern type BrickGetOrientation extends BrickGateBase with
	read orientation: Orientation
end

--- Outputs a brick owner's name. The player itself only while they are online.
declare extern type BrickGetOwner extends BrickGateBase with
	read owner: Player?

	read ownerName: string
end

--- Outputs a brick's world-space rotation. Inside a microchip, the outermost
--- microchip brick's.
declare extern type BrickGetRotation extends BrickGateBase with
	read rotation: Rotator
end

--- Outputs a brick's size. Extent is the size after its orientation.
declare extern type BrickGetSize extends BrickGateBase with
	read size: Vector3

	read extent: Vector3
end

--- Base of the gates that read or write one setting of a referenced brick.
declare extern type BrickPropertyBase extends BrickGateBase with
	property: BrickProperty
end

--- Reads the selected setting of the referenced brick when executed.
declare extern type GetBrickProperty extends BrickPropertyBase with
	read value: WireValue
end

--- Writes Value into the selected setting of the referenced brick when executed.
declare extern type SetBrickProperty extends BrickPropertyBase with
	value: WireValue
end

--- Outputs the brick containing a position on a grid; others' bricks only if the
--- gate's owner may detect others' entities.
declare extern type BrickGetAtLocalPosition extends ExecBase with
	grid: Entity?

	position: Vector3

	read brick: Brick?
end

--- Places a brick on a grid if it fits and the gate's owner has build permission
--- there. Cannot place gates or microchips.
declare extern type BrickPlace extends ExecBase with
	grid: Entity?

	brickAsset: BrickAsset?

	position: Vector3

	orientation: Orientation

	--- Full size of a procedural brick; ignored for other bricks.
	size: Vector3

	color: Color

	material: BrickMaterial

	read brick: Brick?
end

--- Stops the enclosing loop microchip once the current iteration finishes.
declare extern type CallableBreak extends ExecBase with
end

--- Base for gates that act on a character.
declare extern type CharacterBase extends ExecBase with
	--- Entity to operate on.
	character: (Character | Player)?
end

--- Adds the selected brick to the first available slot. Procedural bricks use the
--- supplied size.
declare extern type CharacterAddInventoryBrick extends CharacterBase with
	brickAsset: BrickAsset?

	--- Size of a procedural brick.
	proceduralSize: Vector3

	--- How many the stack holds. Zero is an infinite stack.
	count: integer
end

--- Adds the selected entity type to the first available inventory slot.
declare extern type CharacterAddInventoryEntity extends CharacterBase with
	entityType: EntityType?

	--- How many the stack holds. Zero is an infinite stack.
	count: integer
end

--- Adds a configured item, brick, or entity entry to the first available inventory
--- slot.
declare extern type CharacterAddInventoryEntry extends CharacterBase with
end

--- Adds the selected item type to the first available inventory slot.
declare extern type CharacterAddInventoryItem extends CharacterBase with
	item: ItemType?
end

--- Adds a customized item to the first available slot.
declare extern type CharacterAddInventoryItemAdv extends CharacterBase with
	itemType: ItemType?

	damageMultiplier: number

	weaponSpeedMultiplier: number

	itemScale: number

	itemNameOverride: string

	projectileOverride: ProjectileType?

	projectileScaleMultiplier: number

	overrideColors: boolean
end

--- Returns a character's aim origin and direction.
declare extern type CharacterGetAim extends CharacterBase with
	read origin: Vector3

	read direction: Vector3

	localAim: boolean
end

--- Returns a player's current reserve amount for a weapon resource.
declare extern type CharacterGetAmmo extends CharacterBase with
	resource: WeaponResource?

	--- Current amount held in the player's reserve.
	read amount: integer
end

--- Returns the player's current zero-based main inventory slot. -1 when none is
--- active.
declare extern type CharacterGetCurrentInventorySlot extends CharacterBase with
	--- Current zero-based main inventory slot, or -1 when none is active.
	read slot: integer
end

--- Returns a player's accumulated damage and damage limit.
declare extern type CharacterGetDamage extends CharacterBase with
	read damage: number

	read damageLimit: number
end

--- Reads a specific inventory slot and outputs its item, brick asset or entity
--- type.
declare extern type CharacterGetInventoryEntry extends CharacterBase with
	slot: integer

	read item: Object?

	read brickAsset: BrickAsset?

	read entityType: EntityType?
end

--- Returns a player's scale, where 1 is normal size.
declare extern type CharacterGetScale extends CharacterBase with
	read scale: number
end

--- Returns the chamber amount for a weapon resource in a specific inventory slot.
declare extern type CharacterGetWeaponChamberAmmo extends CharacterBase with
	--- Zero-based main inventory slot containing the weapon.
	slot: integer

	resource: WeaponResource?

	--- Current amount loaded in the weapon's chamber.
	read amount: integer
end

--- Adds to a player's reserve for a weapon resource, clamped to the team's
--- configured limits.
declare extern type CharacterGrantAmmo extends CharacterBase with
	resource: WeaponResource?

	--- Amount added to the player's reserve.
	amount: integer
end

--- Adds to a player's accumulated damage. Negative amounts heal.
declare extern type CharacterIncDamage extends CharacterBase with
	amount: number
end

--- Adds chamber ammo to a weapon resource in a specific inventory slot. Stops at
--- the weapon's limit.
declare extern type CharacterIncWeaponChamberAmmo extends CharacterBase with
	--- Zero-based main inventory slot containing the weapon.
	slot: integer

	resource: WeaponResource?

	--- Amount added to the chamber.
	amount: integer
end

--- Sets a player's reserve amount for a weapon resource.
declare extern type CharacterSetAmmo extends CharacterBase with
	resource: WeaponResource?

	--- New reserve amount.
	amount: integer
end

--- Changes the active AI behavior on a bot character. Empty clears the bot's AI.
declare extern type CharacterSetBotAI extends CharacterBase with
	--- AI behavior to attach to the bot. Empty clears the bot's AI.
	botAI: BotAIType?
end

--- Sets how much damage the player has taken.
declare extern type CharacterSetDamage extends CharacterBase with
	damage: number
end

--- Places the selected brick in a specific inventory slot. Procedural bricks use
--- the supplied size.
declare extern type CharacterSetInventoryBrick extends CharacterBase with
	slot: integer

	brickAsset: BrickAsset?

	--- Size of a procedural brick.
	proceduralSize: Vector3

	--- How many the stack holds. Zero is an infinite stack.
	count: integer
end

--- Places the selected entity type in a specific inventory slot.
declare extern type CharacterSetInventoryEntity extends CharacterBase with
	slot: integer

	entityType: EntityType?

	--- How many the stack holds. Zero is an infinite stack.
	count: integer
end

--- Replaces a specific inventory slot with a configured item, brick, or entity
--- entry.
declare extern type CharacterSetInventoryEntry extends CharacterBase with
	slot: integer
end

--- Places the selected item type in a specific inventory slot.
declare extern type CharacterSetInventoryItem extends CharacterBase with
	slot: integer

	item: ItemType?
end

--- Replaces a specific slot with a customized item.
declare extern type CharacterSetInventoryItemAdv extends CharacterBase with
	slot: integer

	itemType: ItemType?

	damageMultiplier: number

	weaponSpeedMultiplier: number

	itemScale: number

	itemNameOverride: string

	projectileOverride: ProjectileType?

	projectileScaleMultiplier: number

	overrideColors: boolean
end

--- Scales a player along with their movement, camera, held items and the
--- projectiles and damage they deal.
declare extern type CharacterSetScale extends CharacterBase with
	scale: number
end

--- Temporarily allows or denies a gameplay permission for a character. Overrides
--- their team's setting.
declare extern type CharacterSetTempPermission extends CharacterBase with
	permissionTagStr: Permission

	permissionEnable: boolean
end

--- Sets the chamber amount for a weapon resource in a specific inventory slot,
--- clamped to the weapon's limits.
declare extern type CharacterSetWeaponChamberAmmo extends CharacterBase with
	--- Zero-based main inventory slot containing the weapon.
	slot: integer

	resource: WeaponResource?

	--- New chamber amount.
	amount: integer
end

--- Shows a titled hint on one player's screen.
declare extern type CharacterShowHint extends CharacterBase with
	hintTitle: string

	hintText: string
end

--- Returns the current character for a persistent player reference.
declare extern type CharacterGetFromController extends ExecBase with
	read character: Character?

	playerState: (Character | Player)?
end

--- Base of the gates that select a player-spawnable component type in the details
--- panel and act through a brick or component ref.
declare extern type ComponentGateBase extends ExecBase with
	--- Component type this gate acts on; empty or a type players can add to bricks.
	componentType: ComponentType?
end

--- Base of the gates that act on a brick ref's component of the selected type.
declare extern type BrickComponentGateBase extends ComponentGateBase with
	brick: Brick?
end

--- Adds a component of the selected type to the brick when executed and outputs a
--- reference to it, or to the one already there.
declare extern type AddComponent extends BrickComponentGateBase with
	read component: Component?
end

--- Outputs a reference to the brick's component of the selected type when executed,
--- or an empty reference when the brick has none.
declare extern type GetComponent extends BrickComponentGateBase with
	read component: Component?
end

--- Removes the brick's component of the selected type after the current update when
--- executed. Only components that can be added with the applicator are removed;
--- admin-only and zone components also need the gate owner's permission to place
--- them.
declare extern type RemoveComponent extends BrickComponentGateBase with
end

--- Base of the gates that read or write a wire-exposed property of a referenced
--- component.
declare extern type ComponentPropertyGateBase extends ComponentGateBase with
	component: Component?

	--- Port name of the selected wire-exposed property.
	propertyName: string
end

--- Reads the selected property of the referenced component when executed.
declare extern type GetComponentProperty extends ComponentPropertyGateBase with
	read value: WireValue
end

--- Writes Value into the selected property of the referenced component when
--- executed, converting it to the property's type. Wired properties are left alone.
declare extern type SetComponentProperty extends ComponentPropertyGateBase with
	value: WireValue
end

--- Outputs the brick a referenced component is on.
declare extern type ComponentGetBrick extends ExecBase with
	component: Component?

	read brick: Brick?
end

--- Base for gates that act on an entity; setting Entity alone does not run it.
declare extern type EntityBase extends ExecBase with
	--- Entity to operate on.
	entity: Entity?
end

--- Moves an entity by a world-space offset and adds rotation to non-player
--- entities.
declare extern type EntityAddLocationRotation extends EntityBase with
	vector: Vector3

	rotation: Rotator
end

--- Adds linear velocity and, for physics entities, angular velocity.
declare extern type EntityAddVelocity extends EntityBase with
	vector: Vector3

	rotation: Vector3
end

--- Replaces an entity's custom properties with a copy of Source's.
declare extern type EntityCopyCustomProperties extends EntityBase with
	--- Entity to copy from.
	source: (Entity | Player)?
end

--- Destroys one entity created by a prefab spawner.
declare extern type EntityDestroySpawned extends EntityBase with
end

--- Destroys the entire prefab spawn containing the supplied entity.
declare extern type EntityDestroySpawnedPrefab extends EntityBase with
end

--- Returns the angular velocity of a physics-simulated entity.
declare extern type EntityGetAngularVelocity extends EntityBase with
	read angularVelocity: Vector3
end

--- Outputs the value stored under Key on an entity, player or dynamic grid. Found
--- reports whether the key existed.
declare extern type EntityGetCustomProperty extends EntityBase with
	key: string

	read value: WireValue

	read found: boolean
end

--- Returns what a dropped item holds and who dropped it.
declare extern type EntityGetDropContents extends EntityBase with
	--- Whether the entity was dropped by a player; every other output is empty when
	--- it isn't.
	read isDrop: boolean

	--- Brick, Entity, Prefab, Item or Resource.
	read kind: string

	read itemName: string

	read count: integer

	read infinite: boolean

	read dropper: Player?
end

--- Returns an entity's world-space movement velocity.
declare extern type EntityGetLinearVelocity extends EntityBase with
	read linearVelocity: Vector3
end

--- Returns an entity's world-space location.
declare extern type EntityGetLocation extends EntityBase with
	read vector: Vector3
end

--- Returns an entity's world-space location and rotation.
declare extern type EntityGetLocationRotation extends EntityBase with
	read vector: Vector3

	read rotation: Rotator
end

--- Returns an entity's world-space rotation.
declare extern type EntityGetRotation extends EntityBase with
	read rotation: Rotator
end

--- Returns how fast an entity is moving, regardless of direction.
declare extern type EntityGetSpeed extends EntityBase with
	--- The magnitude of the entity's linear velocity.
	read speed: number
end

--- Returns an entity's custom tag.
declare extern type EntityGetTag extends EntityBase with
	read tag: string
end

--- Returns the game mode team assigned to an entity or dynamic brick grid.
declare extern type EntityGetTeam extends EntityBase with
	--- The game mode team assigned to the entity or brick grid.
	read team: Team?
end

--- Returns an entity's linear and angular velocity.
declare extern type EntityGetVelocity extends EntityBase with
	read vector: Vector3

	read rotation: Vector3
end

--- Returns the world-space velocity at a point on a moving or rotating entity.
declare extern type EntityGetVelocityAtPoint extends EntityBase with
	point: Vector3

	read linearVelocity: Vector3
end

--- Returns whether an entity or brick grid is frozen; non-physics and global grids
--- return true, rigid-jointed children use their outermost welded or kinematic
--- parent's state.
declare extern type EntityIsFrozen extends EntityBase with
	--- Whether the entity's outermost rigid body is not simulating physics.
	read frozen: boolean
end

--- Plays the selected one-shot sound attached to an entity.
declare extern type EntityPlayAudioAt extends EntityBase with
	audioDescriptor: OneShotAudio?

	volumeMultiplier: number

	pitchMultiplier: number

	innerRadius: number

	maxDistance: number

	spatialization: boolean
end

--- Teleports an entity from one destination frame to another. Keeps its relative
--- position and rotation.
declare extern type EntityRelativeTeleport extends EntityBase with
	--- Brick marking the frame the entity's relative position and rotation are
	--- measured from.
	sourceBrick: Brick?

	destinationBrick: Brick?
end

--- Removes Key from an entity's custom properties. Found reports whether anything
--- was removed.
declare extern type EntityRemoveCustomProperty extends EntityBase with
	key: string

	read found: boolean
end

--- Sets the angular velocity of a physics-simulated entity.
declare extern type EntitySetAngularVelocity extends EntityBase with
	angularVelocity: Vector3
end

--- Stores Value under Key on an entity, player or dynamic grid.
declare extern type EntitySetCustomProperty extends EntityBase with
	key: string

	value: WireValue
end

--- Freezes or unfreezes a movable entity.
declare extern type EntitySetFrozen extends EntityBase with
	frozen: boolean
end

--- Sets a player's gravity direction from the supplied rotation.
declare extern type EntitySetGravityDirection extends EntityBase with
	rotation: Rotator
end

--- Sets an entity's world-space linear velocity.
declare extern type EntitySetLinearVelocity extends EntityBase with
	linearVelocity: Vector3
end

--- Teleports an entity to a world-space location without changing its rotation.
declare extern type EntitySetLocation extends EntityBase with
	vector: Vector3
end

--- Teleports an entity to a world-space location and rotation.
declare extern type EntitySetLocationRotation extends EntityBase with
	vector: Vector3

	rotation: Rotator
end

--- Sets an entity's world-space rotation without moving it.
declare extern type EntitySetRotation extends EntityBase with
	rotation: Rotator
end

--- Assigns a custom tag to an entity.
declare extern type EntitySetTag extends EntityBase with
	tag: string
end

--- Assigns a game mode team to an entity or dynamic brick grid. An empty team
--- clears its allegiance.
declare extern type EntitySetTeam extends EntityBase with
	--- Game mode team to assign to the entity or brick grid.
	team: Team?
end

--- Replaces an entity's linear velocity and, for physics entities, angular
--- velocity.
declare extern type EntitySetVelocity extends EntityBase with
	vector: Vector3

	rotation: Vector3
end

--- Shows or hides a physics object or dynamic brick grid; hidden ones render only
--- for players with a hidden-brick tool.
declare extern type EntitySetVisible extends EntityBase with
	visible: boolean
end

--- Limits who sees a physics object or dynamic brick grid to one player or team;
--- independent of Set Entity Visible.
declare extern type EntitySetVisibleTo extends EntityBase with
	--- Player or team that sees the entity. Empty means everyone.
	visibleTo: (Character | Player | Team)?
end

--- Teleports an entity above the connected destination brick and matches its
--- facing.
declare extern type EntityTeleport extends EntityBase with
	--- Brick to teleport the entity above.
	teleportPoint: Brick?
end

--- Base of the gates that read or write a setting of the world's environment.
declare extern type EnvironmentPropertyBase extends ExecBase with
	--- Name of the selected environment settings group.
	environment: string

	--- Name of the selected environment setting.
	propertyName: string
end

--- Reads the selected environment setting when executed.
declare extern type GetEnvironmentProperty extends EnvironmentPropertyBase with
	read value: WireValue
end

--- Writes Value into the selected environment setting, converted and limited as the
--- environment dialog would. Locked settings are left alone.
declare extern type SetEnvironmentProperty extends EnvironmentPropertyBase with
	value: WireValue
end

--- Finds an online player's persistent reference by username, display name, or user
--- ID.
declare extern type FindPlayer extends ExecBase with
	--- Username, display name, or user ID. Exact, prefix, or substring match on
	--- either name.
	query: string

	--- The matching player's persistent reference. None when no online player
	--- matches.
	read player: Player?
end

--- Sends a chat message to every player.
declare extern type GamemodeBroadcastChatMessage extends ExecBase with
	message: string
end

--- Shows a short status message to every player. Can flash repeated text.
declare extern type GamemodeBroadcastStatusMessage extends ExecBase with
	message: string

	flashIfUnchanged: boolean
end

--- Returns the current game mode round number.
declare extern type GamemodeGetCurrentRound extends ExecBase with
	read roundNumber: integer
end

--- Returns one player's integer leaderboard value for a named key.
declare extern type GamemodeGetLeaderboardValue extends ExecBase with
	playerState: (Character | Player)?

	key: string

	read value: integer
end

--- Returns the game mode team assigned to a character.
declare extern type GamemodeGetTeam extends ExecBase with
	character: (Character | Player)?

	read team: Team?
end

--- Finds a game mode team by its configured name.
declare extern type GamemodeGetTeamByName extends ExecBase with
	teamName: string

	read team: Team?
end

--- Returns a team's integer leaderboard value for a named key.
declare extern type GamemodeGetTeamLeaderboardValue extends ExecBase with
	team: Team?

	key: string

	read value: integer
end

--- Returns a team's configured display name.
declare extern type GamemodeGetTeamName extends ExecBase with
	team: Team?

	read teamName: string
end

--- Adds an amount to one player's integer leaderboard value for a named key.
declare extern type GamemodeIncrementLeaderboardValue extends ExecBase with
	playerState: (Character | Player)?

	key: string

	value: integer
end

--- Adds an amount to a team's integer leaderboard value for a named key.
declare extern type GamemodeIncrementTeamLeaderboardValue extends ExecBase with
	team: Team?

	key: string

	value: integer
end

--- Ends the round with the supplied player as winner or their team instead. An
--- empty player is a draw.
declare extern type GamemodePlayerWins extends ExecBase with
	player: (Character | Player)?

	teamWinsInstead: boolean
end

--- Sets one player's integer leaderboard value for a named key.
declare extern type GamemodeSetLeaderboardValue extends ExecBase with
	playerState: (Character | Player)?

	key: string

	value: integer
end

--- Moves a player to the supplied team regardless of join restrictions. An empty
--- team unassigns them.
declare extern type GamemodeSetTeam extends ExecBase with
	playerState: (Character | Player)?

	team: Team?

	pinPlayerToTeam: boolean
end

--- Sets a team's integer leaderboard value for a named key.
declare extern type GamemodeSetTeamLeaderboardValue extends ExecBase with
	team: Team?

	key: string

	value: integer
end

--- Pins or unpins a player on their current team.
declare extern type GamemodeSetTeamPinned extends ExecBase with
	playerState: (Character | Player)?

	pinned: boolean
end

--- Ends the round with the supplied team as winner. An empty team is a draw.
declare extern type GamemodeTeamWins extends ExecBase with
	team: Team?
end

--- Samples the current vehicle controls of a character or persistent player.
declare extern type GetInputs extends ExecBase with
	--- The Character or persistent Player whose inputs will be sampled.
	player: (Character | Player)?

	--- The player's movement input on the X axis.
	read inputForward: number

	--- The player's movement input on the Y axis.
	read inputRight: number

	--- The player's movement input on the Z axis.
	read inputUp: number

	--- The player's normalized mouse pitch input while using mouse steering.
	read inputPitch: number

	--- The player's normalized mouse yaw input while using mouse steering.
	read inputYaw: number

	--- The player's normalized vehicle roll input.
	read inputRoll: number

	--- Mouse wheel input since the previous execution: up is 1 and down is -1.
	read inputMouseWheel: number

	--- True while the player holds Fire without a held item, interactable, or
	--- grabbable target.
	read pressedLeftMouse: boolean

	--- True while the player holds Alt Fire and their held weapon does not use it.
	read pressedRightMouse: boolean

	--- True while the seated player holds Use Paint Tool and their seat disables
	--- held items and interaction.
	read pressedE: boolean

	--- True while the seated player holds Toggle Inventory and their seat disables
	--- held items and interaction.
	read pressedQ: boolean

	--- True while the seated player holds Walk.
	read pressedC: boolean
end

--- Returns the location and rotation of this gate brick or its outermost containing
--- microchip.
declare extern type GetOwnTransform extends ExecBase with
	read location: Vector3

	read rotation: Rotator
end

--- Base of the map gates, which act on the Map Var connected to Map Var Ref.
declare extern type MapVarBase extends ExecBase with
	mapVarRef: MapVar?
end

--- Removes every key and value from the connected map.
declare extern type MapVarClear extends MapVarBase with
end

--- Replaces the destination map with every key and value from Source.
declare extern type MapVarCopyFrom extends MapVarBase with
	sourceRef: MapVar?
end

--- Looks up Key in the connected map and outputs its Value. Found reports whether
--- the key existed; a missing key outputs the default Value.
declare extern type MapVarGet extends MapVarBase with
	key: WireValue

	read value: WireValue

	read found: boolean
end

--- Writes every key from the connected map into the connected Array Var.
declare extern type MapVarGetKeys extends MapVarBase with
	arrayVarRef: ArrayVar?

	includeDead: boolean
end

--- Outputs how many key and value pairs are stored in the connected map.
declare extern type MapVarGetLength extends MapVarBase with
	read length: integer
end

--- Writes every value from the connected map into the connected Array Var.
declare extern type MapVarGetValues extends MapVarBase with
	arrayVarRef: ArrayVar?
end

--- Checks whether Key exists in the connected map.
declare extern type MapVarHas extends MapVarBase with
	key: WireValue

	read found: boolean
end

--- Removes Key and its value from the connected map. Found reports whether anything
--- was removed.
declare extern type MapVarRemove extends MapVarBase with
	key: WireValue

	read found: boolean
end

--- Stores Value in the connected map under Key.
declare extern type MapVarSet extends MapVarBase with
	key: WireValue

	value: WireValue
end

--- Plays a non-spatial sound for one player.
declare extern type PlayClientAudio extends ExecBase with
	player: (Character | Player)?

	audioDescriptor: OneShotAudio?

	volumeMultiplier: number

	pitchMultiplier: number
end

--- Plays a non-spatial sound for every player.
declare extern type PlayGlobalAudio extends ExecBase with
	audioDescriptor: OneShotAudio?

	volumeMultiplier: number

	pitchMultiplier: number
end

--- Base of the gates that act on one player.
declare extern type PlayerStateBase extends ExecBase with
	playerState: (Character | Player)?
end

--- Base of the dialog gates.
declare extern type PlayerStateDialogBase extends PlayerStateBase with
	title: string

	message: string

	read clickedBy: Player?
end

--- Opens a titled dialog for one player. OK Clicked fires when they confirm,
--- Declined otherwise.
declare extern type PlayerStateShowMessageBox extends PlayerStateDialogBase with
end

--- Asks one player to confirm an action. OK Clicked fires on OK, Declined
--- otherwise.
declare extern type PlayerStateShowOkCancelBox extends PlayerStateDialogBase with
end

--- Asks one player to type a line of text. OK Clicked gives the text, Declined
--- otherwise.
declare extern type PlayerStateShowTextInputBox extends PlayerStateDialogBase with
	read text: string
end

--- Asks one player a Yes/No question. Yes Clicked fires on Yes, Declined otherwise.
declare extern type PlayerStateShowYesNoBox extends PlayerStateDialogBase with
end

--- Removes the player's current character and respawns them.
declare extern type PlayerStateForceRespawn extends PlayerStateBase with
end

--- Returns the name currently shown for a player or bot.
declare extern type PlayerStateGetDisplayName extends PlayerStateBase with
	read displayName: string
end

--- Returns a player's persistent account ID as text.
declare extern type PlayerStateGetUserId extends PlayerStateBase with
	read userId: UserId
end

--- Returns a player's account user name.
declare extern type PlayerStateGetUserName extends PlayerStateBase with
	read userName: string
end

--- Checks whether a player has a named gameplay permission.
declare extern type PlayerStateHasPermission extends PlayerStateBase with
	permissionName: Permission

	read hasPermission: boolean
end

--- Checks whether a player belongs to a named permissions role.
declare extern type PlayerStateHasRole extends PlayerStateBase with
	roleName: RoleName

	read hasRole: boolean
end

--- Checks whether a player is trusted by the owner of this gate's brick.
declare extern type PlayerStateIsTrustedByBrickOwner extends PlayerStateBase with
	brickHandle: Brick?

	read isTrusted: boolean
end

--- Allows or prevents a player from respawning.
declare extern type PlayerStateSetCanRespawn extends PlayerStateBase with
	--- When false, the player is moved to spectator and held there until set back
	--- to true. Builder mode bypasses this.
	canRespawn: boolean
end

--- Sends a chat message only one player can see.
declare extern type PlayerStateShowChatMessage extends PlayerStateBase with
	message: string
end

--- Shows a short status message on one player's screen.
declare extern type PlayerStateShowStatusMessage extends PlayerStateBase with
	message: string
end

--- Creates or updates styled HUD text for one player.
declare extern type PlayerStateDisplayText extends ExecBase with
	playerState: (Character | Player)?

	--- Rich text content to display. Supports markup like <b>, <i>, <font="Name">,
	--- <size="24">, <color="FF0000">, <spacing="100">, <skew="1">,
	--- <outline="000000" width="2" sharp="true">, <emoji>, and <icon>.
	text: string

	font: Font?

	--- Base bold and italic style inherited by unstyled runs.
	typeface: TextTypeface

	--- Screen anchor as a percentage (X: 0 = left, 1 = right; Y: 0 = top, 1 =
	--- bottom).
	anchor: Vector2

	--- Offset from the anchor in DPI-scaled screen pixels.
	position: Vector2

	--- Rotation angle in degrees.
	angle: number

	--- Layering order among display texts. Higher values draw on top.
	zOrder: integer

	--- Horizontal and vertical scale factors.
	scale: Vector2

	--- Point of the text placed at Position, from (0,0) top-left to (1,1)
	--- bottom-right; negative X follows Justification.
	pivot: Vector2

	--- Base font size in points.
	fontSize: number

	--- Text color.
	fontColor: Color

	--- Uniform tracking in thousandths of an em. Negative values tighten.
	letterSpacing: number

	--- Italic slant of the glyphs.
	skew: number

	--- Multiplier applied to each line's height.
	lineHeight: number

	--- Font outline thickness in pixels. 0 disables the outline.
	outlineSize: integer

	--- Font outline color.
	outlineColor: Color

	--- Use sharp mitered corners instead of rounded outline corners.
	miteredOutline: boolean

	--- Width in DPI-scaled screen pixels before text wraps. 0 disables wrapping.
	wrapWidth: number

	--- Drop-shadow offset in DPI-scaled screen pixels.
	shadowOffset: Vector2

	--- Drop-shadow color and opacity.
	shadowColor: Color

	--- Draw a background box behind the text.
	background: boolean

	--- Color and opacity of the background box.
	backgroundColor: Color

	--- Extra padding around the text in DPI-scaled screen pixels.
	backgroundPadding: Vector2

	--- Corner radius of the background box in DPI-scaled screen pixels.
	backgroundCornerRadius: number

	--- Text alignment. Also affects which side of the anchor the text grows from.
	justification: DisplayTextJustification

	--- Duration in seconds to interpolate from the previous state to the new state.
	--- 0 for instant.
	transition: number

	--- Easing curve applied to the transition interpolation.
	easing: DisplayTextEasing

	--- How long the text remains visible in seconds. 0 for infinite.
	lifetime: number

	--- ID of the text to create or update. 0 uses an ID unique to this gate.
	textId: integer

	--- ID actually used for the text, including the per-gate ID when Text ID is 0.
	read textIdOut: integer
end

--- Returns the persistent player reference for a character or player entity.
declare extern type PlayerStateGetFromEntity extends ExecBase with
	entity: Character?

	read playerState: Player?
end

--- Spawns a prefab relative to this gate.
declare extern type PrefabSpawner extends ExecBase with
	prefab: Prefab

	spawnOffset: Vector3

	spawnOffsetRotation: Rotator

	spawnVelocity: Vector3

	lifetime: number

	--- Maximum live prefab instances spawned by this gate. Zero is unlimited.
	limit: integer

	read entity: Entity?

	function DestroyAll(self): ()
end

--- Writes text to the server log with a Wire Graph prefix.
declare extern type PrintToConsole extends ExecBase with
	--- Message written to the server log.
	text: string
end

--- Base of the gates that select a gamemode team rule and act on the copy a player
--- or team is under.
declare extern type RuleGateBase extends ExecBase with
	--- Class name of the rule this gate acts on.
	ruleType: string

	--- Name of the selected setting of the rule. Only the property gates select
	--- one.
	propertyName: string
end

--- Base of the gates that act on a player's own copies of rules. A player's copies
--- override their team's and are cleared when they die.
declare extern type PlayerRuleGateBase extends RuleGateBase with
	--- Player whose own rules the gate acts on.
	character: (Character | Player)?
end

--- Gives a player their own copy of the rule they are under.
declare extern type AddPlayerRule extends PlayerRuleGateBase with
end

--- Reads a setting of the rule a player is under, or the rule's default when none
--- applies.
declare extern type GetPlayerRuleProperty extends PlayerRuleGateBase with
	read value: WireValue
end

--- Returns whether a rule applies to a player, from their own copy, their team or
--- the gamemode.
declare extern type HasPlayerRule extends PlayerRuleGateBase with
	read hasRule: boolean
end

--- Removes a player's own copy of a rule.
declare extern type RemovePlayerRule extends PlayerRuleGateBase with
end

--- Writes a setting of a player's own copy of a rule. Validation matches the
--- gamemode dialog.
declare extern type SetPlayerRuleProperty extends PlayerRuleGateBase with
	value: WireValue
end

--- Base of the gates that act on a team's temporary copies of rules. They override
--- the team's configured rules until the next round or a reset.
declare extern type TeamRuleGateBase extends RuleGateBase with
	--- Team whose temporary rules the gate acts on.
	team: Team?
end

--- Gives a team a temporary copy of the rule it is under.
declare extern type AddTeamRule extends TeamRuleGateBase with
end

--- Reads a setting of the rule a team is under, or the rule's default when none
--- applies.
declare extern type GetTeamRuleProperty extends TeamRuleGateBase with
	read value: WireValue
end

--- Returns whether a rule applies to a team, from its temporary copy, its
--- configuration or the gamemode.
declare extern type HasTeamRule extends TeamRuleGateBase with
	read hasRule: boolean
end

--- Removes a team's temporary copy of a rule.
declare extern type RemoveTeamRule extends TeamRuleGateBase with
end

--- Writes a setting of a team's temporary copy of a rule. Validation matches the
--- gamemode dialog.
declare extern type SetTeamRuleProperty extends TeamRuleGateBase with
	value: WireValue
end

--- Spawns the selected projectile type's normal impact explosion at this gate.
declare extern type SpawnExplosion extends ExecBase with
	--- Projectile type whose normal impact explosion is spawned. Empty or
	--- projectiles without an impact explosion do nothing.
	projectileType: ProjectileType?

	--- Brick-local offset from this gate, or from its containing microchip when
	--- used inside one.
	spawnOffset: Vector3

	--- Scales the explosion's radius, damage, and spawned projectiles.
	scaleMultiplier: number

	--- Scales damage dealt by the explosion. Negative values heal.
	damageMultiplier: number

	--- Character credited for damage and spawned projectiles. Empty leaves the
	--- explosion uncredited.
	instigator: (Character | Player)?
end

--- Spawns the projectile type's normal impact explosion at a world position.
declare extern type SpawnExplosionAt extends ExecBase with
	--- Projectile type whose normal impact explosion is spawned. Empty or
	--- projectiles without an impact explosion do nothing.
	projectileType: ProjectileType?

	--- Absolute world position where the explosion is spawned.
	worldPosition: Vector3

	--- Scales the explosion's radius, damage, and spawned projectiles.
	scaleMultiplier: number

	--- Scales damage dealt by the explosion. Negative values heal.
	damageMultiplier: number

	--- Character credited for damage and spawned projectiles. Empty leaves the
	--- explosion uncredited.
	instigator: (Character | Player)?
end

--- Traces a ray or sphere from a configurable world or local origin.
declare extern type Sweep extends ExecBase with
	--- Objects must block the selected collision channel. No Additional Restriction
	--- skips this.
	collisionChannel: SweepCollisionChannel

	detectBricks: boolean

	detectPlayers1: boolean

	detectPlayers2: boolean

	detectPlayers3: boolean

	detectPlayers4: boolean

	detectPhysics: boolean

	detectMap: boolean

	--- Off by default. Sweeps saved before drops existed pass through them.
	detectDrops: boolean

	read hitLocation: Vector3

	read hitNormal: Vector3

	read hitDistance: number

	read hitEntity: Entity?

	read hitBrick: Brick?

	--- Color of the hit object. Transparent if it has no color.
	read hitColor: Color

	--- Start position of the sweep in world space.
	origin: Vector3

	--- Direction of the sweep (normalized).
	direction: Vector3

	--- Maximum distance of the sweep.
	distance: number

	--- Radius of the sphere sweep. 0 = raycast.
	radius: number

	--- If true, Origin and Direction are relative to the brick's transform.
	relative: boolean

	ignoreOwningGrid: boolean

	--- Entity to ignore during the sweep.
	ignoreEntity: (Entity | Player)?

	--- Object array variable whose entries are ignored during the sweep.
	additionalIgnoredEntities: ArrayVar?
end

--- Traces a ray or sphere outward from this brick in a chosen local direction.
declare extern type SweepSimple extends ExecBase with
	--- Objects must block the selected collision channel. No Additional Restriction
	--- skips this.
	collisionChannel: SweepCollisionChannel

	detectBricks: boolean

	detectPlayers1: boolean

	detectPlayers2: boolean

	detectPlayers3: boolean

	detectPlayers4: boolean

	detectPhysics: boolean

	detectMap: boolean

	--- Off by default. Sweeps saved before drops existed pass through them.
	detectDrops: boolean

	read hitLocation: Vector3

	read hitNormal: Vector3

	read hitDistance: number

	read hitEntity: Entity?

	read hitBrick: Brick?

	--- Color of the hit object. Transparent if it has no color.
	read hitColor: Color

	--- Brick-local axis to sweep along. Rotates with the brick's orientation.
	direction: Direction

	--- Maximum distance of the sweep, measured from the brick's surface.
	distance: number

	--- Radius of the sphere sweep. 0 = raycast.
	radius: number

	--- Full cone angle in degrees applied as random per-sweep variance. 0 disables.
	spreadConeAngle: number

	spreadBiasedTowardsCenter: boolean
end

--- Base of the Var gates.
declare extern type VarBase extends ExecBase with
	varRef: Var?

	value: WireValue
end

--- Reads the value stored in the connected Var.
declare extern type VarGet extends VarBase with
end

--- Adds Value to the connected numeric or vector Var.
declare extern type VarIncrement extends VarBase with
end

--- Replaces the value stored in the connected Var.
declare extern type VarSet extends VarBase with
	changeType: boolean
end

--- Triggers the selected projectile type's impact explosion when this brick is
--- destroyed.
declare extern type ExplodeWhenDestroyed extends Component with
	--- Whether this brick spawns an explosion when destroyed by destruction.
	enabled: boolean

	--- Projectile type whose normal impact explosion is spawned. Empty or
	--- projectiles without an impact explosion do nothing.
	projectileType: ProjectileType?

	--- Brick-local offset from the center of the component brick.
	spawnOffset: Vector3

	--- Scales the explosion's radius, damage, and projectiles.
	scaleMultiplier: number

	--- Scales damage dealt by the explosion. Negative values heal.
	damageMultiplier: number

	--- Seconds to wait after the brick is destroyed before spawning the explosion.
	delay: number

	--- Wire input. Character credited for damage and spawned projectiles. Empty
	--- uses the destruction's instigator if any.
	instigator: (Character | Player)?
end

--- Spawns the selected projectile type's normal impact explosion when triggered.
declare extern type ExplosionSpawner extends Component with
	--- Projectile type whose normal impact explosion is spawned. Empty or
	--- projectiles without an impact explosion do nothing.
	projectileType: ProjectileType?

	--- Brick-local offset from the center of the component brick.
	spawnOffset: Vector3

	--- Scales the explosion's radius, damage, and projectiles.
	scaleMultiplier: number

	--- Scales damage dealt by the explosion. Negative values heal.
	damageMultiplier: number

	--- Wire input. Character credited for damage and spawned projectiles. Empty
	--- leaves the explosion uncredited.
	instigator: (Character | Player)?

	--- Wire exec input. Spawns one explosion each time it is triggered.
	function Explode(self): ()
end

--- Base of the math gates that turn one number into another.
declare extern type FloatFloatBase extends Component with
	input: number

	read output: number
end

--- Rounds a decimal up to the nearest whole value. Example: -2.8 outputs -2.
declare extern type Ceil extends FloatFloatBase with
end

--- Rounds a decimal down to the nearest whole value. Example: -2.2 outputs -3.
declare extern type Floor extends FloatFloatBase with
end

--- Returns the angle in radians whose cosine is Input. Example: 0 outputs pi / 2.
declare extern type MathAcos extends FloatFloatBase with
end

--- Returns the inverse hyperbolic cosine of Input. Example: 1 outputs 0.
declare extern type MathAcosh extends FloatFloatBase with
end

--- Returns the angle in radians whose sine is Input. Example: 1 outputs pi / 2.
declare extern type MathAsin extends FloatFloatBase with
end

--- Returns the inverse hyperbolic sine of Input.
declare extern type MathAsinh extends FloatFloatBase with
end

--- Returns the angle in radians whose tangent is Input, between -pi / 2 and pi / 2.
--- Example: 1 outputs pi / 4.
declare extern type MathAtan extends FloatFloatBase with
end

--- Returns the inverse hyperbolic tangent of Input. Input must be between -1 and 1.
declare extern type MathAtanh extends FloatFloatBase with
end

--- Returns the cosine of Input in radians.
declare extern type MathCos extends FloatFloatBase with
end

--- Returns the hyperbolic cosine of Input.
declare extern type MathCosh extends FloatFloatBase with
end

--- Converts an angle from degrees to radians. Example: 180 degrees outputs pi
--- radians.
declare extern type MathDegreesToRadians extends FloatFloatBase with
end

--- Raises Euler's number e to the power of Input. Example: Input 1 outputs about
--- 2.718.
declare extern type MathExp extends FloatFloatBase with
end

--- Returns the natural logarithm of Input. Input must be positive. Example: e
--- outputs 1.
declare extern type MathLn extends FloatFloatBase with
end

--- Converts an angle from radians to degrees. Example: pi radians outputs 180
--- degrees.
declare extern type MathRadiansToDegrees extends FloatFloatBase with
end

--- Returns the sine of Input in radians.
declare extern type MathSin extends FloatFloatBase with
end

--- Returns the hyperbolic sine of Input.
declare extern type MathSinh extends FloatFloatBase with
end

--- Returns the non-negative square root of decimal Input. Example: 9 outputs 3.
--- Negative inputs output NaN.
declare extern type MathSqrt extends FloatFloatBase with
end

--- Returns the tangent of Input measured in radians.
declare extern type MathTan extends FloatFloatBase with
end

--- Returns the hyperbolic tangent of Input.
declare extern type MathTanh extends FloatFloatBase with
end

--- Rounds a decimal to the nearest whole value. Halves round up.
declare extern type Round extends FloatFloatBase with
end

--- Formats a Unix timestamp with date placeholders in UTC or server local time.
declare extern type FormatDate extends Component with
	--- Time in seconds since the Unix epoch.
	unixEpoch: integer

	--- Date format string. Uses strftime placeholders like %Y, %m, %d.
	format: string

	--- Format in UTC instead of the server's local timezone.
	useUTC: boolean

	read output: string

	read success: boolean
end

--- Synchronously executes the bound Function Definition.
declare extern type FunctionCall extends Component with
	definition: MicrochipFunctionDefinition?

	--- Unwired inputs use definition defaults unless their corresponding override
	--- is enabled.
	input0: WireValue

	input1: WireValue

	input2: WireValue

	input3: WireValue

	input4: WireValue

	input5: WireValue

	input6: WireValue

	input7: WireValue

	read output0: WireValue

	read output1: WireValue

	read output2: WireValue

	read output3: WireValue

	read output4: WireValue

	read output5: WireValue

	read output6: WireValue

	read output7: WireValue

	read aborted: boolean

	abortReason: CallableAbortReason

	read iterationsExecuted: integer

	function Exec(self): ()
end

--- Defines a named input to the containing Function Definition.
declare extern type FunctionInput extends Component with
	portLabel: string

	portOrder: number

	--- Type and value used when nothing is wired to this input.
	defaultValue: WireValue

	--- The value this input received for the current call.
	read value: WireValue
end

--- Defines a named output of the containing Function Definition.
declare extern type FunctionOutput extends Component with
	portLabel: string

	portOrder: number

	--- Type and value used when the function body doesn't write this output.
	defaultValue: WireValue

	--- Value the function body returns.
	read value: WireValue
end

--- Returns whether the supplied team is the special builder team.
declare extern type GamemodeIsBuilderTeam extends Component with
	team: Team?

	read result: boolean
end

--- Returns whether the supplied team is the special unaffiliated team.
declare extern type GamemodeIsUnaffiliatedTeam extends Component with
	team: Team?

	read result: boolean
end

--- Returns the current UTC Unix timestamp in whole seconds.
declare extern type GetUnixEpoch extends Component with
	--- Current UTC time in seconds since the Unix epoch.
	read unixEpoch: integer
end

--- Outputs which type of value is on the wire.
declare extern type GetValueType extends Component with
	input: WireValue

	read type: WireKind
end

--- Completes a checkpoint course or goal when a player interacts with the brick.
declare extern type GoalPoint extends Component with
end

--- Drives toward a standalone target axis or a controller-provided world rotation.
declare extern type Gyroscope extends Component with
	--- Whether the gyroscope holds the grid upright.
	enabled: boolean

	--- Whether unwired vehicle engines can automatically control this gyroscope.
	discoverable: boolean

	--- Angular stiffness of the upright spring (acceleration mode).
	strength: number

	--- Damping ratio; actual damping = Damping*2*sqrt(Strength).
	damping: number

	--- Torque limit of the corrective drive; 0 = unlimited.
	maxForce: number

	--- World-space direction the brick's local Z is driven toward.
	targetAxis: Vector3
end

--- Continuously outputs a player's vehicle movement, steering, and button inputs
--- over wires.
declare extern type InputSplitter extends Component with
	--- Character or persistent player supplying control input.
	character: (Character | Player)?

	--- The player's movement input on the X axis.
	read inputForward: number

	--- The player's movement input on the Y axis.
	read inputRight: number

	--- The player's movement input on the Z axis.
	read inputUp: number

	--- The player's normalized mouse pitch input while using mouse steering.
	read inputPitch: number

	--- The player's normalized mouse yaw input while using mouse steering.
	read inputYaw: number

	--- The player's normalized vehicle roll input.
	read inputRoll: number

	--- One-frame mouse wheel input: up is 1 and down is -1.
	read inputMouseWheel: number

	--- True while the player holds Fire without a held item, interactable, or
	--- grabbable target.
	read pressedLeftMouse: boolean

	--- True while the player holds Alt Fire and their held weapon does not use it.
	read pressedRightMouse: boolean

	--- True while the seated player holds Use Paint Tool and their seat disables
	--- held items and interaction.
	read pressedE: boolean

	--- True while the seated player holds Toggle Inventory and their seat disables
	--- held items and interaction.
	read pressedQ: boolean

	--- True while the seated player holds Walk.
	read pressedC: boolean
end

--- Chooses a value in the selected enum from an integer. Numbers outside the range
--- clamp or wrap.
declare extern type IntegerToEnum extends Component with
	input: integer

	--- Wrap out-of-range inputs around the valid range instead of clamping to it.
	wrap: boolean

	read output: WireValue
end

--- Shows a message to the player, logs a console tag, and/or plays a sound when the
--- brick is interacted with.
declare extern type Interact extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	interactSound: OneShotAudio?

	--- If this is set to anything, a player will see that message upon clicking the
	--- brick.
	message: string

	--- Optional text printed to the server console when the brick is interacted
	--- with.
	consoleTag: string
end

--- Returns the opposite rotation.
declare extern type InvertRotation extends Component with
	input: Quat

	read output: Quat
end

--- Returns the pickup asset that grants the supplied item asset.
declare extern type ItemToPickup extends Component with
	--- Item asset to find a pickup for.
	input: ItemType?

	--- Pickup asset that grants the item.
	read output: Object?
end

--- Base for all joints.
declare extern type JointBase extends Component with
	--- Wire exec input. Disconnects the joint, leaving a socket on a target grid
	--- where one fits.
	function Disconnect(self): ()

	--- Wire exec input. Connects the joint to the nearest free socket or wheel.
	function Connect(self): ()
end

--- Base for joints driven by a physics constraint.
declare extern type ConstraintJointBase extends JointBase with
	--- Damping for the joint.
	damping: number
end

--- A bearing joint.
declare extern type JointBearing extends ConstraintJointBase with
	--- Whether we have a limit angle.
	bLimitAngle: boolean

	--- Limit angle if in use.
	limitAngle: number

	--- Computed current angle of the bearing.
	read currentAngle: number

	--- Whether angles are a 0-1 fraction of a full turn instead of degrees.
	anglesArePercentages: boolean

	--- Whether this joint's rotation direction is reversed (set during mirror
	--- operations).
	reversed: boolean
end

--- A ball-and-socket joint that allows the attached entity to spin and swing freely
--- in all directions.
declare extern type JointBall extends JointBearing with
end

--- A bearing players can operate directly by clicking to toggle it open/closed, or
--- holding interact and dragging the mouse to rotate it.
declare extern type JointInteractiveBearing extends JointBearing with
	--- Whether interacting toggles the bearing, or which mouse movement turns it
	--- while a player holds something hanging from it.
	dragAxis: DragAxis

	--- Click mode: whether the bearing is turned to its limit angle instead of
	--- resting at 0.
	toggled: boolean

	--- Click mode: which way the bearing turns to open.
	clickDirection: ClickDirection

	--- Click mode: degrees per second the bearing's target travels between its two
	--- ends.
	clickSpeed: number

	--- Click mode: damping of the joint's travel, as a share of the damping that
	--- just stops it swinging past its end.
	clickDamping: number

	--- Degrees turned per unit of mouse movement. Negative turns the other way.
	sensitivity: number

	--- The power with which a player turns the bearing.
	power: number

	--- Whether a player is holding something that hangs from the bearing or from a
	--- joint linked to it.
	read held: boolean

	--- The character holding on, if any.
	read holdingCharacter: Character?

	--- Played when the joint leaves its shut position.
	openSound: OneShotAudio?

	--- Played when the joint gets back to its shut position.
	closeSound: OneShotAudio?

	--- How near its shut or fully open position the joint counts as there, for the
	--- sounds and for sticking, in degrees.
	proximityTolerance: number

	--- Drag modes: whether the joint, let go within ProximityTolerance of shut, is
	--- pulled shut and held there.
	stickShut: boolean

	--- Drag modes: whether the joint, let go within ProximityTolerance of fully
	--- open, is pulled there and held.
	stickOpen: boolean

	--- False locks the joint: it goes to its starting position and stays there, and
	--- no player can click or hold it.
	enabled: boolean

	--- Played when a player clicks or grabs the joint while it is locked.
	lockedSound: OneShotAudio?

	--- Whether the joint shuts itself once it has been open and untouched for
	--- AutoCloseTime.
	autoClose: boolean

	--- Seconds the joint stays open and untouched before it shuts itself.
	autoCloseTime: number
end

--- A motorized bearing that spins at Speed with the given Power.
declare extern type JointMotor extends JointBearing with
	--- Whether to generate rotational force. If disabled, this component acts
	--- identically to a bearing.
	enabled: boolean

	--- The target angular speed of the motor.
	speed: number

	--- The power with which the motor tries to rotate.
	power: number
end

--- A motor on a ball: turns the attached entity about each of the joint's three
--- axes at a set speed.
declare extern type JointBallMotor extends JointMotor with
	--- Speed the motor turns the attached entity about the joint's X axis, in the
	--- units of Speed. Speed itself is the turn about Z, the stick.
	swingSpeedX: number

	--- Speed the motor turns the attached entity about the joint's Y axis, in the
	--- units of Speed.
	swingSpeedY: number
end

--- A bearing that rotates to a target angle.
declare extern type JointServo extends JointBearing with
	--- Whether to generate rotational force. If disabled, this component acts
	--- identically to a bearing.
	enabled: boolean

	--- The target angle for the servo to rotate to.
	targetAngle: number

	--- The power with which the servo tries to rotate towards the target.
	power: number

	--- Drag applied to smooth the servo's movement when active. Low values
	--- oscillate like a spring.
	activeDamping: number

	--- If the servo is active, the maximum rotational force it can apply. 0 means
	--- no limit.
	forceLimit: number

	--- True if the servo is at its destination.
	read stopped: boolean
end

--- A servo on a ball: turns the attached entity to a rotation about the ball and
--- holds it there.
declare extern type JointBallServo extends JointServo with
	--- Rotation the servo holds the attached entity at about the ball.
	targetRotation: Rotator
end

--- The basic slider joint.
declare extern type JointSlider extends ConstraintJointBase with
	--- The current position of the slider along its path.
	read currentPosition: number

	--- Whether to just use the range 0-1 for the slider's position.
	positionsArePercentages: boolean

	--- Whether positions are measured from the opposite end (set during mirror
	--- operations).
	reversed: boolean
end

--- A slider players can operate directly by clicking to move it between ends, or
--- holding interact and dragging the mouse to slide it.
declare extern type JointInteractiveSlider extends JointSlider with
	--- Whether interacting toggles the slider, or which mouse movement moves it
	--- while a player holds something hanging from it.
	dragAxis: DragAxis

	--- Click mode: whether the slider is at its far end instead of its near end.
	toggled: boolean

	--- Click mode: studs per second the slider's target travels at between its two
	--- ends; 0 sends it there at once.
	clickSpeed: number

	--- Click mode: damping of the joint's travel, as a share of the damping that
	--- just stops it swinging past its end.
	clickDamping: number

	--- Studs moved per unit of mouse movement. Negative reverses direction.
	sensitivity: number

	--- The power with which a player moves the slider.
	power: number

	--- Whether a player is holding something that hangs from the slider or from a
	--- joint linked to it.
	read held: boolean

	--- The character holding on, if any.
	read holdingCharacter: Character?

	--- Played when the joint leaves its shut position.
	openSound: OneShotAudio?

	--- Played when the joint gets back to its shut position.
	closeSound: OneShotAudio?

	--- How near its shut or fully open position the joint counts as there, for the
	--- sounds and for sticking, in studs.
	proximityTolerance: number

	--- Drag modes: whether the joint, let go within ProximityTolerance of shut, is
	--- pulled shut and held there.
	stickShut: boolean

	--- Drag modes: whether the joint, let go within ProximityTolerance of fully
	--- open, is pulled there and held.
	stickOpen: boolean

	--- False locks the joint: it goes to its starting position and stays there, and
	--- no player can click or hold it.
	enabled: boolean

	--- Played when a player clicks or grabs the joint while it is locked.
	lockedSound: OneShotAudio?

	--- Whether the joint shuts itself once it has been open and untouched for
	--- AutoCloseTime.
	autoClose: boolean

	--- Seconds the joint stays open and untouched before it shuts itself.
	autoCloseTime: number
end

--- Slider with a velocity target.
declare extern type JointMotorSlider extends JointSlider with
	--- Whether to generate positional force. If disabled, this component acts
	--- identically to a regular slider.
	enabled: boolean

	--- The target positional speed of the motor.
	speed: number

	--- The power with which the motor slider tries to move the attached entity.
	power: number
end

--- Slider with a position target.
declare extern type JointServoSlider extends JointSlider with
	--- Whether to generate positional force. If disabled, this component acts
	--- identically to a regular slider.
	enabled: boolean

	--- The target location for the servo slider to move to.
	targetPosition: number

	--- The power with which the servo slider tries to move towards the target.
	power: number

	--- If the servo is active, the top speed that it can move at. 0 means no top
	--- speed.
	topSpeed: number

	--- Scale applied to calculated speed; higher values ease in and out more
	--- quickly. speed = clamp((target position - current position) * Exponent, -Top
	--- Speed, Top Speed)
	exponent: number

	--- True if the servo is at its destination.
	read stopped: boolean
end

--- A wheel joint. Spaces the placed wheel apart from the joint with steering and
--- suspension.
declare extern type JointWheel extends ConstraintJointBase with
	--- Whether unwired vehicle engines can automatically control this wheel.
	discoverable: boolean

	--- Whether the drive motor is enabled.
	enabled: boolean

	--- The target angular speed of the motor.
	driveSpeed: number

	--- The power with which the wheel tries to rotate.
	drivePower: number

	--- Whether the wheel can steer.
	steerEnabled: boolean

	--- The amount of steer for the wheel, from -1.0 to 1.0.
	steer: number

	--- The maximum steering angle in degrees in each direction.
	steerLimitDegree: number

	--- The power with which wheel tries to steer.
	steerPower: number

	--- Whether the suspension is enabled.
	suspensionEnabled: boolean

	--- The force with which the suspension tries to keep the wheel straight in
	--- front of the wheel joint.
	suspensionStiffness: number

	--- The drag applied to the suspension to smooth its movement. Set this low for
	--- a "springy" suspension with lots of oscillation.
	suspensionDamping: number

	--- Distance between the attached wheel and the joint brick. Changing it
	--- recreates the joint.
	jointDistance: number

	--- Whether the wheel drives on its own when no engine is driving it. Off by
	--- default so the wheel doesn't spin while you connect it to an engine.
	driveWhenNotAttachedToEngine: boolean

	--- Whether this wheel is allowed to brake. Wheels that can't brake ignore the
	--- engine's braking torque multiplier and just dampen as if no key was held.
	canBrake: boolean

	--- Allows an engine to straighten out wheels that are pointing the wrong way by
	--- steering them.
	allowEngineSteerCorrect: boolean

	--- Whether this joint's rotation direction is reversed (set during mirror
	--- operations).
	reversed: boolean
end

--- Base for rigid joints. Welds the target to this grid and moves it along one axis
--- to a set value. Collisions cannot push it back.
declare extern type JointRigidBase extends JointBase with
	--- How the commanded value chases its target.
	interpMode: RigidJointInterpMode

	--- Smooth mode: approximate time to reach the target (s).
	smoothTime: number

	--- Linear mode: constant speed. Smooth mode: speed cap, 0 = unlimited.
	--- Degrees/s for bearings, cm/s for sliders.
	topSpeed: number

	--- True while the grids are rigidly joined.
	read welded: boolean

	--- True once the value has reached its target.
	read stopped: boolean
end

--- A rigid joint on a ball: holds its welded target at an exact rotation about the
--- ball.
declare extern type JointBallRigid extends JointRigidBase with
	--- Rotation the welded entity is held at about the ball, in the joint's own
	--- axes.
	targetRotation: Rotator
end

--- A rigid bearing that turns its welded target to Target Angle. Collisions cannot
--- push it off that angle.
declare extern type JointRigidBearing extends JointRigidBase with
	--- Target angle in degrees, or a 0-1 fraction of a full turn when angles are
	--- percentages.
	targetAngle: number

	--- Whether `targetAngle` is a 0-1 fraction of a full turn rather than degrees.
	anglesArePercentages: boolean

	--- Whether this joint's rotation direction is reversed (set during mirror
	--- operations).
	reversed: boolean

	--- Current angle, in the same units as Target Angle.
	read currentAngle: number
end

--- A rigid bearing a player clicks open and shut: it sets its own Target Angle, and
--- nothing can push it off that angle.
declare extern type JointRigidInteractiveBearing extends JointRigidBearing with
	--- Whether the bearing is turned to its open angle instead of resting at 0.
	toggled: boolean

	--- Which way the bearing turns to open.
	clickDirection: ClickDirection

	--- Degrees a click opens the bearing by.
	openAngle: number

	--- How near its shut position the joint counts as shut, for the sounds, in
	--- degrees.
	proximityTolerance: number

	--- False locks the joint: it goes to its starting position and stays there, and
	--- no player can click or hold it.
	enabled: boolean

	--- Played when a player clicks or grabs the joint while it is locked.
	lockedSound: OneShotAudio?

	--- Whether the joint shuts itself once it has been open and untouched for
	--- AutoCloseTime.
	autoClose: boolean

	--- Seconds the joint stays open and untouched before it shuts itself.
	autoCloseTime: number

	--- Played when the joint leaves its shut position.
	openSound: OneShotAudio?

	--- Played when the joint gets back to its shut position.
	closeSound: OneShotAudio?
end

--- A rigid slider that moves its welded target to Target Position. Collisions
--- cannot push it off that position.
declare extern type JointRigidSlider extends JointRigidBase with
	--- Target position in studs from one end, or a 0-1 fraction of travel when
	--- positions are percentages.
	targetPosition: number

	--- Whether `targetPosition` is a 0-1 fraction of travel rather than studs.
	positionsArePercentages: boolean

	--- Whether positions are measured from the opposite end (set during mirror
	--- operations).
	reversed: boolean

	--- Current position, in the same units as Target Position.
	read currentPosition: number
end

--- A rigid slider a player clicks from end to end: it sets its own Target Position,
--- and nothing can push it off that position.
declare extern type JointRigidInteractiveSlider extends JointRigidSlider with
	--- Whether the slider is at its far end instead of its near end.
	toggled: boolean

	--- How near its shut position the joint counts as shut, for the sounds, in
	--- studs.
	proximityTolerance: number

	--- False locks the joint: it goes to its starting position and stays there, and
	--- no player can click or hold it.
	enabled: boolean

	--- Played when a player clicks or grabs the joint while it is locked.
	lockedSound: OneShotAudio?

	--- Whether the joint shuts itself once it has been open and untouched for
	--- AutoCloseTime.
	autoClose: boolean

	--- Seconds the joint stays open and untouched before it shuts itself.
	autoCloseTime: number

	--- Played when the joint leaves its shut position.
	openSound: OneShotAudio?

	--- Played when the joint gets back to its shut position.
	closeSound: OneShotAudio?
end

--- Analytic (raycast) wheel joint. Drives the chassis body with suspension + tire
--- forces instead of a physics constraint.
declare extern type JointWheelSuspension extends JointBase with
	--- Damping for the joint.
	damping: number

	discoverable: boolean

	--- Whether the attached cosmetic wheel mesh is visible.
	wheelVisible: boolean

	--- Whether the drive motor is enabled.
	enabled: boolean

	--- The target angular speed of the motor; ignored while an engine drives the
	--- wheel.
	driveSpeed: number

	--- The power with which the wheel tries to rotate.
	drivePower: number

	--- Whether the wheel can steer.
	steerEnabled: boolean

	--- The amount of steer for the wheel, from -1.0 to 1.0.
	steer: number

	--- Maximum steer angle in degrees, reached at Steer 1.0.
	steerLimitDegree: number

	steerPower: number

	--- Whether the suspension is enabled.
	suspensionEnabled: boolean

	suspensionStiffness: number

	suspensionDamping: number

	--- Height of the bottom of suspension travel relative to the joint default
	--- point.
	suspensionOffset: number

	--- Length of suspension travel. Full compression sits this far above the
	--- offset.
	suspensionLength: number

	--- Distance between the attached wheel and the joint brick.
	jointDistance: number

	driveWhenNotAttachedToEngine: boolean

	canBrake: boolean

	allowEngineSteerCorrect: boolean

	--- Scales this wheel's tire friction, on top of its engine's
	--- `wheelFrictionMultiplier`.
	frictionMultiplier: number

	--- Whether this joint's rotation direction is reversed (set during mirror
	--- operations).
	reversed: boolean
end

--- Base for brick-attached dynamic lights.
declare extern type LightBase extends Component with
	--- Whether the light is enabled.
	enabled: boolean

	--- The brightness of the light, in lumens (much dimmer than real-world lumens).
	brightness: number

	--- The radius of the light, in centimeters.
	radius: number

	--- The fixed color of the light.
	color: ByteColor

	--- Whether the light uses the color of the brick it is attached to instead of
	--- the manual one.
	useBrickColor: boolean

	--- Whether the light casts a shadow.
	castShadows: boolean

	--- When the light is visible based on whether Lumen hardware ray tracing is
	--- enabled.
	rayTracingVisibility: LightRayTracingVisibility
end

--- Emits omnidirectional light from a brick.
declare extern type PointLight extends LightBase with
	--- Whether the light tries to approximate the shape of the brick with a
	--- capsule.
	matchBrickShape: boolean
end

--- Emits a directional cone of light from a brick.
declare extern type SpotLight extends LightBase with
	--- The rotation of the light. Default points down.
	rotation: Rotator

	--- Inner cone angle of the spot light in degrees. Sensible range is between 1
	--- and 80.
	innerConeAngle: number

	--- Outer cone angle of the spot light in degrees. Sensible range is between 1
	--- and 80. Must be greater than inner cone angle.
	outerConeAngle: number
end

--- Base of the gates that combine two booleans into one.
declare extern type LogicalBinaryBase extends Component with
	inputA: boolean

	inputB: boolean

	read output: boolean
end

--- Outputs true only when both inputs are true.
declare extern type LogicalAND extends LogicalBinaryBase with
end

--- Outputs false only when both inputs are true.
declare extern type LogicalNAND extends LogicalBinaryBase with
end

--- Outputs true only when both inputs are false.
declare extern type LogicalNOR extends LogicalBinaryBase with
end

--- Outputs true when either input is true.
declare extern type LogicalOR extends LogicalBinaryBase with
end

--- Outputs true when exactly one input is true.
declare extern type LogicalXOR extends LogicalBinaryBase with
end

--- Outputs the opposite of the input.
declare extern type LogicalNOT extends Component with
	input: boolean

	read output: boolean
end

--- Combines linear red, green, blue, and alpha channel values into a color.
declare extern type MakeColor extends Component with
	r: number

	g: number

	b: number

	a: number

	read output: Color
end

--- Parses an sRGB hex color into a linear color. Invalid text outputs black.
declare extern type MakeColorHex extends Component with
	hex: string

	read output: Color
end

--- Builds a linear color from 0-255 sRGB channel values.
declare extern type MakeColorSRGB extends Component with
	r: integer

	g: integer

	b: integer

	a: integer

	read output: Color
end

--- Combines raw X, Y, Z, and W components into a quaternion without normalizing.
declare extern type MakeQuaternion extends Component with
	x: number

	y: number

	z: number

	w: number

	--- Resulting quaternion. Not normalized.
	read output: Quat
end

--- Combines Pitch, Yaw, and Roll degrees into one rotation.
declare extern type MakeRotation extends Component with
	pitch: number

	yaw: number

	roll: number

	read output: Rotator
end

--- Combines separate X, Y, and Z numbers into one vector.
declare extern type MakeVector extends Component with
	x: number

	y: number

	z: number

	read output: Vector3
end

--- Stores values under unique keys and provides a Map Var Ref for map gates.
declare extern type MapVar extends Component with
	--- The entries. Assigning a table retypes the map, with number keys stored as
	--- integers.
	value: {[WireValue]: WireValue}

	--- Reference to this map, for the map gates.
	read mapVarRef: MapVar
end

--- Returns the angle in radians from the positive X axis to the point (X, Y).
--- Example: Y 1 and X 0 outputs pi / 2.
declare extern type MathAtan2 extends Component with
	y: number

	x: number

	read output: number
end

--- Returns the logarithm of Input in the chosen Base. Input and Base must be
--- positive. Example: Input 100 with Base 10 outputs 2.
declare extern type MathLogBase extends Component with
	input: number

	base: number

	read output: number
end

--- Raises the decimal Input to the decimal Exponent. Example: Input 3 with Exponent
--- 2 outputs 9. A negative input with a fractional exponent outputs NaN.
declare extern type MathPow extends Component with
	input: number

	exponent: number

	read output: number
end

--- A microchip brick that holds a separate internal wire board brick grid.
declare extern type Microchip extends Component with
	read internalBrickGrid: Grid?
end

--- Runs the contained board synchronously Count times and then emits Completed.
declare extern type MicrochipCountFor extends Microchip with
	read aborted: boolean

	abortReason: CallableAbortReason

	read iterationsExecuted: integer

	--- Only for a loop outside any callable body; inside one the loop always
	--- finishes within its caller's run.
	runAcrossTicks: boolean

	read running: boolean

	count: integer

	firstIndex: integer

	step: integer

	function Exec(self): ()
end

--- Runs the contained board synchronously for each element in an array variable.
declare extern type MicrochipForEachArray extends Microchip with
	read aborted: boolean

	abortReason: CallableAbortReason

	read iterationsExecuted: integer

	--- Only for a loop outside any callable body; inside one the loop always
	--- finishes within its caller's run.
	runAcrossTicks: boolean

	read running: boolean

	arrayVarRef: ArrayVar?

	function Exec(self): ()
end

--- Runs the contained board synchronously for each entry in a map variable.
declare extern type MicrochipForEachMap extends Microchip with
	read aborted: boolean

	abortReason: CallableAbortReason

	read iterationsExecuted: integer

	--- Only for a loop outside any callable body; inside one the loop always
	--- finishes within its caller's run.
	runAcrossTicks: boolean

	read running: boolean

	mapVarRef: MapVar?

	function Exec(self): ()
end

--- A microchip whose inner board runs start to finish each time a Function Call
--- gate bound to it fires.
declare extern type MicrochipFunctionDefinition extends Microchip with
	--- Reference to this function definition, for Function Call gates and data
	--- wires.
	read definition: MicrochipFunctionDefinition
end

--- Placed inside a microchip grid. Acts as a rerouter that appears as an input port
--- on the parent microchip brick. Wires from outside the microchip connect to the
--- port; wires inside connect from this brick.
declare extern type MicrochipInput extends Component with
	--- User-facing port name shown on the parent microchip.
	portLabel: string

	--- Orders ports whose IO bricks share the same position.
	portOrder: number

	callableDefault: WireValue

	read callableMirror: WireValue
end

--- Placed inside a microchip grid. Acts as a rerouter that appears as an output
--- port on the parent microchip brick. Wires inside the microchip connect to this
--- brick; wires outside connect from the port.
declare extern type MicrochipOutput extends Component with
	--- User-facing port name shown on the parent microchip.
	portLabel: string

	--- Orders ports whose IO bricks share the same position.
	portOrder: number

	callableDefault: WireValue

	read callableResult: WireValue
end

--- Reports whether A and B differ by no more than Tolerance. Supports numbers,
--- vectors, rotators, quaternions, and colors; a negative tolerance is treated as
--- 0.
declare extern type NearlyEqual extends Component with
	inputA: WireValue

	inputB: WireValue

	--- Applied per component for structured values.
	tolerance: number

	read output: boolean
end

--- Plays a one-shot sound from the brick each time Play is triggered.
declare extern type OneShotAudioEmitter extends Component with
	--- Audio data.
	audioDescriptor: OneShotAudio?

	--- Volume multiplier.
	volumeMultiplier: number

	--- Pitch multiplier.
	pitchMultiplier: number

	--- Start time in source seconds where playback begins.
	startTime: number

	--- End time in source seconds where playback stops (0 plays to the natural
	--- end).
	endTime: number

	--- Duration in seconds to fade in when playback starts.
	fadeInTime: number

	--- Duration in seconds to fade out at the end of playback or when stopped.
	fadeOutTime: number

	--- The distance before the audio will begin to fade out.
	innerRadius: number

	--- The distance at which the audio can no longer be heard.
	maxDistance: number

	--- Whether the audio plays in 3D from the brick.
	spatialization: boolean

	--- Whether this sound plays repeatedly when enabled.
	enableRepeat: boolean

	--- How often the sound will repeat.
	repeatTime: number

	--- An applied randomness on the repeat time.
	repeatVariance: number

	--- Number of times the sound plays per trigger when repeating.
	repeatCount: number

	--- Wire exec input: plays the sound once, or starts the repeat loop when repeat
	--- is enabled.
	function Play(self): ()

	--- Wire exec input: stops the currently playing sound and cancels the repeat
	--- loop.
	function Stop(self): ()
end

--- Makes a brick emit particles.
declare extern type ParticleEmitter extends Component with
	--- Whether the emitter should be active.
	enabled: boolean

	--- Particle descriptor asset.
	particleDescriptor: Particle?

	--- Runtime only: which descriptor is currently registered in the subsystem.
	read registeredDescriptor: Particle?
end

--- Base for pickup spawners. Displays a collectible pickup above its brick and
--- respawns it after collection.
declare extern type PickupBase extends Component with
	stacking: PickupStacking

	--- When true, players can collect the pickup even if only part of it fits in
	--- their inventory (excess is lost). When false, the pickup stays until the
	--- full amount fits.
	ignoreOverflow: boolean

	--- The live pickup currently spawned above this brick, or `nil` if none is
	--- active.
	read pickupInstance: Pickup?

	--- Whether the pickup is currently enabled and can be picked up.
	read showPickupEnabled: boolean
end

--- Spawns an item or ammo pickup above the brick.
declare extern type PickupItem extends PickupBase with
	--- The pickup to use.
	pickupClass: PickupType?

	--- How many of its item a pickup gives at once.
	itemCount: number

	--- Whether the pickup should be enabled.
	pickupEnabled: boolean

	--- Whether the pickup should re-enable after a minigame reset.
	pickupRespawnOnMinigameReset: boolean

	--- Delay before the pickup is enabled after a minigame reset.
	pickupMinigameResetRespawnDelay: number

	--- Whether the pickup should automatically be disabled after being picked up.
	pickupAutoDisableOnPickup: boolean

	--- How long the pickup should be disabled after being picked up. Set to 0 to
	--- disable it permanently.
	pickupRespawnTime: number

	--- Whether the pickup renders as a translucent ghost while disabled.
	renderTranslucentWhenDisabled: boolean

	--- Multiplier applied to the damage of the item this pickup grants.
	damageMultiplier: number

	--- Scales weapon simulation speed of the item this pickup grants.
	weaponSpeedMultiplier: number

	--- Custom name shown for the item this pickup grants. Empty keeps the item's
	--- default name.
	itemNameOverride: string

	--- Projectile fired by the weapon this pickup grants. Empty keeps the weapon's
	--- default.
	projectileOverride: ProjectileType?

	--- Scales projectiles fired by the weapon this pickup grants.
	projectileScaleMultiplier: number

	--- Allows you to pick what face of the brick the item will be spawned on.
	--- Relative to the brick grid, not the brick itself!
	pickupOffsetDirection: Direction

	--- Allows you to configure how the item should float from the brick it was
	--- spawned on.
	pickupOffsetDistance: number

	--- Rotation of the pickup.
	pickupRotation: Rotator

	--- Allows you to scale the pickup. Pretty silly!
	pickupScale: number

	--- Whether to override the pickup's default mesh colors with custom ones.
	overridePickupColors: boolean

	--- Master enable for having any animation at all.
	pickupAnimationEnabled: boolean

	--- Defines the axis that the pickup animation should rotate around and bob up
	--- and down on.
	pickupAnimationAxis: Axis

	--- Sets whether the animation axis is relative to the world or the pickup
	--- itself.
	pickupAnimationAxisLocal: boolean

	--- How fast the pickup spins around the axis, in turns per second. Negative
	--- values reverse the spin.
	pickupSpinSpeed: number

	--- How fast the pickup bobs up and down. Value is in Hz.
	pickupBobSpeed: number

	--- How far the pickup bobs up and down. Value is in CM.
	pickupBobHeight: number

	--- Offsets the animation. Pickups with the same value move in sync.
	pickupAnimationPhase: number
end

--- Base for spawners whose pickup grants bricks, an entity, or a prefab.
declare extern type StackPickupBase extends PickupBase with
	--- How many the stack holds each time it appears.
	count: integer

	--- Gives an infinite stack instead of Count.
	infinite: boolean

	spawnEnabled: boolean

	--- Seconds until the stack comes back after being taken. 0 leaves it gone until
	--- the next round or until it is enabled again.
	respawnTime: number

	--- How far above the brick the stack hangs.
	offsetDistance: number
end

--- Spawns a pickup that grants a stack of bricks.
declare extern type PickupBrick extends StackPickupBase with
	brickAsset: BrickAsset?

	--- Size of a procedural brick. A size it can't be made at gives its default
	--- size.
	proceduralSize: Vector3
end

--- Spawns a pickup that grants a placeable entity.
declare extern type PickupEntity extends StackPickupBase with
	entityType: EntityType?
end

--- Spawns a pickup that adds a prefab to the player's inventory (unlike
--- `Component.PrefabSpawn`, which spawns the prefab directly in the world).
declare extern type PickupPrefab extends StackPickupBase with
	--- An uploaded prefab, pinned in the world and saved with it.
	prefab: Prefab
end

--- Spawns a prefab at the brick's location when placed or loaded. Respawns the
--- prefab if all spawned entities are destroyed.
declare extern type PrefabSpawn extends Component with
	prefab: Prefab

	spawnOffset: Vector3

	spawnOffsetRotation: Rotator

	--- Initial velocity in the spawner's local frame, applied to unfrozen spawned
	--- physics objects.
	spawnVelocity: Vector3

	spawnEnable: boolean

	--- Delay before respawn after all spawned entities are destroyed.
	respawnTime: number

	--- Wire output: the primary spawned entity (the dynamic grid, or first entity
	--- for entity-only prefabs).
	read spawnedEntity: Entity?

	--- Wire exec input: destroys all currently spawned instances without re-arming
	--- respawn.
	function Clear(self): ()
end

--- Spawns projectiles in a chosen brick-local direction while the Fire input is
--- held.
declare extern type ProjectileSpawner extends Component with
	--- Projectile class to fire. None disables firing.
	projectileClass: ProjectileType?

	--- One-shot audio played at the spawn location on every burst. None plays
	--- nothing.
	fireSound: OneShotAudio?

	--- Brick-local axis to fire along. Rotates with the brick's orientation.
	direction: Direction

	--- Where on the firing-direction face each projectile spawns.
	spawnLocation: ProjectileSpawnLocation

	--- Shrinks the random spawn region by this many units from each edge. Ignored
	--- for non-random modes.
	spawnMargin: number

	--- Signed distance added to the scaled projectile radius when offsetting it
	--- from the brick face.
	spawnOffsetBias: number

	--- Wire input. Spawns a shot on the rising edge and keeps firing while held
	--- when FireRate > 0.
	enabled: boolean

	--- Number of shots spawned per fire trigger.
	numberOfShots: number

	--- Cone half-angle in degrees applied to per-shot spread. 0 disables spread.
	spreadConeAngle: number

	--- When true, spread is biased toward the cone's center.
	spreadBiasedTowardsCenter: boolean

	--- Seconds between bursts while Fire is held.
	fireRate: number

	--- Prevents restarting Fire from bypassing the time between bursts.
	enforceFireRate: boolean

	--- Scales the projectile's direct and headshot damage.
	damageMultiplier: number

	--- Scales the projectile's launch velocity.
	speedMultiplier: number

	--- Scales the projectile.
	scaleMultiplier: number

	--- Wire-fed instigator; empty leaves the projectile uncredited.
	instigator: (Character | Player)?

	--- Wire-fed homing target entity.
	targetEntity: (Entity | Player)?
end

--- Returns the smallest angle in degrees between two orientations.
declare extern type QuatAngleBetween extends Component with
	inputA: Quat

	inputB: Quat

	read output: number
end

--- Finds the shortest rotation that turns the From direction into To.
declare extern type QuatBetween extends Component with
	from: Vector3

	to: Vector3

	read output: Quat
end

--- Returns the raw four-component dot product of two quaternions.
declare extern type QuatDotProduct extends Component with
	inputA: Quat

	inputB: Quat

	read output: number
end

--- Creates a quaternion that rotates by an angle in degrees around an axis.
declare extern type QuatFromAxisAngle extends Component with
	axis: Vector3

	angle: number

	read output: Quat
end

--- Blends between two orientations by Alpha.
declare extern type QuatSlerp extends Component with
	inputA: Quat

	inputB: Quat

	alpha: number

	--- Use the shortest arc between the inputs. Off follows the raw path between
	--- the quaternions.
	shortestPath: boolean

	--- Clamp Alpha to 0..1.
	clampAlpha: boolean

	read output: Quat
end

--- Breaks a quaternion into its rotation axis and angle in degrees.
declare extern type QuatToAxisAngle extends Component with
	input: Quat

	read axis: Vector3

	read angle: number
end

--- Captures each ExecIn pulse with its data inputs and releases them in order after
--- a delay.
declare extern type QueueBase extends Component with
	dataIn1: WireValue

	dataIn2: WireValue

	dataIn3: WireValue

	dataIn4: WireValue

	dataIn5: WireValue

	dataIn6: WireValue

	dataIn7: WireValue

	dataIn8: WireValue

	read dataOut1: WireValue

	read dataOut2: WireValue

	read dataOut3: WireValue

	read dataOut4: WireValue

	read dataOut5: WireValue

	read dataOut6: WireValue

	read dataOut7: WireValue

	read dataOut8: WireValue

	function ExecIn(self): ()
end

--- Replays each Exec In pulse and its data inputs in arrival order after Seconds To
--- Wait.
declare extern type QueueSeconds extends QueueBase with
	secondsToWait: number
end

--- Replays each Exec In pulse and its data inputs in arrival order after Ticks To
--- Wait.
declare extern type QueueTicks extends QueueBase with
	ticksToWait: number
end

--- Base of the rail followers: clamps the grid it is built on to a rail and rides
--- along it.
declare extern type RailFollowerBase extends Component with
	--- Whether the follower holds on to a rail. Turning it on takes the nearest
	--- rail in reach.
	attached: boolean

	--- Lets the follower swing freely about the rail instead of staying upright on
	--- it.
	freeRotation: boolean

	--- Drag that slows the follower's swing about the rail under Free Rotation.
	rotationDamping: number

	--- Drag that slows the follower along the rail when nothing drives it.
	damping: number

	--- Branch this follower takes at every junction instead of the one the mount
	--- selects; negative follows the mounts.
	branchOverride: number

	--- How far the follower has travelled along its rails since creation, in studs;
	--- backwards counts down.
	read currentPosition: number

	--- Wire exec input. Takes the nearest rail in reach.
	function Connect(self): ()

	--- Wire exec input. Lets go of the rail.
	function Disconnect(self): ()

	--- Wire exec input. Sets Current Position back to zero where the follower is
	--- now.
	function ResetPosition(self): ()
end

--- Slides freely along the rail with physics.
declare extern type RailFollower extends RailFollowerBase with
end

--- Drives itself along the rail at a set speed.
declare extern type RailFollowerMotor extends RailFollowerBase with
	--- Whether the motor drives. Off, the follower slides freely.
	enabled: boolean

	--- Speed the motor drives the follower forward at, in studs per second; under
	--- an engine it is the full-drive speed, and 0 uses the engine's Drive Speed.
	speed: number

	--- How strongly the motor holds its speed.
	power: number

	--- Whether the motor speeds the follower up when it goes slower than its speed.
	canIncreaseSpeed: boolean

	--- Whether the motor slows the follower down when it goes faster than its
	--- speed.
	canDecreaseSpeed: boolean
end

--- Carries its grid along the rail at a constant rate and holds it there exactly.
declare extern type RailFollowerRigid extends RailFollowerBase with
	--- Whether the follower moves. Off, it holds its place on the rail.
	enabled: boolean

	--- Speed the follower moves forward along the rail at, in studs per second;
	--- negative moves backward. Collisions cannot slow it.
	speed: number
end

--- Drives itself along the rail to a target position and holds it there.
declare extern type RailFollowerServo extends RailFollowerBase with
	--- Whether the servo drives. Off, the follower slides freely.
	enabled: boolean

	--- Position the servo drives to and holds, in studs, on the same scale as
	--- Current Position.
	targetPosition: number

	--- How strongly the servo moves toward its target.
	power: number

	--- Fastest the servo moves, in studs per second. 0 means no limit.
	topSpeed: number

	--- Scale applied to the speed.
	exponent: number

	--- True if the servo is at its target.
	read stopped: boolean
end

--- A node of a rail network. Rails are wires between mounts, drawn and collided as
--- solid rails.
declare extern type RailMount extends Component with
	--- Which rail a follower leaving through the front of this mount takes, counted
	--- across the rails on that side.
	forwardBranch: number

	--- Which rail a follower leaving through the back of this mount takes, counted
	--- across the rails on that side.
	backwardBranch: number

	--- Turns the rail about the mount's pin, each axis within MaxRailAngle degrees.
	railAngle: Rotator

	--- How far along the rails from this mount a rail follower counts as nearby, in
	--- studs. 0 turns detection off.
	detectionRange: number

	--- Whether a rail follower is within Detection Range of this mount along the
	--- rails.
	read trainNearby: boolean

	--- The entity of the nearest rail follower in range.
	read nearbyEntity: Entity?
end

--- A rail mount whose outgoing rails apply forward/reverse drive to any non-rigid
--- rail followers riding on them.
declare extern type RailMountPowered extends RailMount with
	--- Whether the rails out of this mount's front drive the followers on them.
	enabled: boolean

	--- Speed the rails out of this mount's front drive followers at, in studs per
	--- second. Negative drives them toward it.
	speed: number

	--- How strongly the rails hold followers to their speed.
	power: number

	--- Whether the rails speed up followers going slower than their speed.
	canIncreaseSpeed: boolean

	--- Whether the rails slow down followers going faster than their speed.
	canDecreaseSpeed: boolean
end

--- Generates a random value between Min and Max on each execution pulse.
declare extern type Random extends Component with
	min: WireValue

	max: WireValue

	read output: WireValue

	function Exec(self): ()
end

--- Outputs the brick this component is attached to.
declare extern type ReadBrick extends Component with
	read brick: Brick?
end

--- Outputs the brick grid this brick is on.
declare extern type ReadBrickGrid extends Component with
	read brickGrid: Grid?
end

--- Maps a number from the input range to the output range with an easing curve.
--- Values outside the input range are not clamped.
declare extern type Remap extends Component with
	--- Value to map from the input range.
	value: number

	--- Value corresponding to the output minimum.
	inputMin: number

	--- Value corresponding to the output maximum.
	inputMax: number

	--- Output produced at the input minimum.
	outputMin: number

	--- Output produced at the input maximum.
	outputMax: number

	--- Easing curve used within the input range.
	easing: EasingFunction

	--- Which end of the curve the ease is applied to. Ignored when the easing is
	--- Linear.
	direction: EasingDirection

	--- Mapped value.
	read output: number
end

--- Visually reroutes wires without changing values.
declare extern type Rerouter extends Component with
end

--- Applies a quaternion rotation to a vector.
declare extern type RotateVector extends Component with
	rotation: Quat

	vector: Vector3

	read output: Vector3
end

--- Returns the forward direction of a quaternion.
declare extern type RotationToDirection extends Component with
	rotation: Quat

	read output: Vector3
end

--- A script-defined brick component. Access custom fields directly on the instance.
--- Exec inputs read as booleans during Execute, and assigning true to an exec
--- output pulses it.
declare extern type ScriptComponent extends Component with
end

--- Bricks the player can sit down on.
declare extern type Seat extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	--- Character that is currently sitting in this seat.
	read sittingCharacter: Character?

	--- Is this seat occupied?
	read isOccupied: boolean

	--- Location when exiting the seat.
	exitOffset: Vector3i

	--- Whether the third person camera rolls with the seat. First person always
	--- rolls.
	rollCameraInThirdPerson: boolean

	--- Selects whether the seated third-person camera pivots at the character's
	--- head height or the center of the brick grid.
	cameraOrigin: SeatCameraOrigin

	--- Local third-person camera offset from the selected origin.
	cameraOriginOffset: Vector3

	--- Scales the camera origin offset with third-person zoom distance.
	scaleCameraOriginOffsetWithZoom: boolean

	--- Initial third-person camera distance when entering this seat.
	thirdPersonStartingZoom: number

	--- Rotation offset from the seated character's forward direction for the
	--- centered third-person camera.
	thirdPersonCameraRotation: Rotator

	--- Selects ground or air vehicle control. Ground (Unlocked) keeps the camera
	--- level. Auto uses flight controls when an aerodynamic surface is on the same
	--- grid.
	seatMode: SeatMode

	--- Keeps the last throttle setting when throttle input is released.
	stickyPlaneThrottle: boolean

	--- When off, Fly Up, Fly Down and Spacebar brake in Ground mode. When on, Fly
	--- Up and Fly Down control aerodynamic pitch, steering controls yaw, and Fly
	--- Down brakes the wheels.
	flyingGroundControls: boolean

	--- Selects roll or yaw for A/D and left-stick horizontal input. Mouse
	--- horizontal uses the other axis.
	airStrafeControl: SeatAirStrafeControl

	--- Overrides the player's horizontal flight inversion setting while this seat
	--- uses flight controls.
	flightInvertXOverride: SeatFlightInvertOverride

	--- Overrides the player's vertical flight inversion setting while this seat
	--- uses flight controls.
	flightInvertYOverride: SeatFlightInvertOverride

	--- Whether seated characters can equip and use held items or interact with
	--- objects.
	allowHeldItems: boolean
end

--- Triggers matching Personal Custom Event gates owned by the same player, or
--- matching object events on the Target brick grid.
declare extern type SendCustomEvent extends Component with
	--- The Custom Event name to trigger.
	eventName: string

	--- Targets the object event on this brick grid. Leave unwired to send a
	--- non-object event.
	target: Grid?

	dataIn1: WireValue

	dataIn2: WireValue

	dataIn3: WireValue

	dataIn4: WireValue

	dataIn5: WireValue

	dataIn6: WireValue

	dataIn7: WireValue

	dataIn8: WireValue

	function ExecIn(self): ()
end

--- Triggers matching Global Custom Event gates regardless of brick ownership, or
--- matching object events on the Target brick grid.
declare extern type SendCustomEventGlobal extends SendCustomEvent with
end

--- Returns the seconds since the current server world started.
declare extern type ServerUptime extends Component with
	read uptime: number
end

--- Marks where a disconnected joint's target can connect again.
declare extern type Socket extends Component with
end

--- Marks a brick as a player spawn point.
declare extern type SpawnPoint extends Component with
	rotatePlayerGravityOnSpawn: boolean

	enable: boolean
end

--- Separates a linear color into red, green, blue, and alpha values.
declare extern type SplitColor extends Component with
	input: Color

	read r: number

	read g: number

	read b: number

	read a: number
end

--- Converts a linear color into 0-255 sRGB channel values.
declare extern type SplitColorSRGB extends Component with
	input: Color

	read r: integer

	read g: integer

	read b: integer

	read a: integer
end

--- Separates a quaternion into its raw X, Y, Z, and W components.
declare extern type SplitQuaternion extends Component with
	input: Quat

	read x: number

	read y: number

	read z: number

	read w: number
end

--- Separates a rotation into Pitch, Yaw, and Roll degrees.
declare extern type SplitRotation extends Component with
	input: Rotator

	read pitch: number

	read yaw: number

	read roll: number
end

--- Separates a vector into its X, Y, and Z numbers.
declare extern type SplitVector extends Component with
	input: Vector3

	read x: number

	read y: number

	read z: number
end

--- Counts Time up in seconds while running.
declare extern type Stopwatch extends Component with
	--- Seconds before firing Expired and stopping. 0 disables the limit.
	limit: number

	--- Elapsed seconds since the timer last started, also the output value.
	read time: number

	function Restart(self): ()

	function Pause(self): ()

	function Resume(self): ()
end

--- Returns the Unicode number for the first character and whether conversion
--- succeeded.
declare extern type StringCharacterToCodepoint extends Component with
	--- String whose first Unicode character will be converted.
	character: string

	read codepoint: integer

	read success: boolean
end

--- Creates a character from a valid Unicode number and reports success.
declare extern type StringCodepointToCharacter extends Component with
	codepoint: integer

	read character: string

	read success: boolean
end

--- Joins Input A and Input B with an optional separator.
declare extern type StringConcatenate extends Component with
	inputA: string

	inputB: string

	separator: string

	read output: string
end

--- Reports whether the input contains the search text.
declare extern type StringContains extends Component with
	input: string

	search: string

	caseSensitive: boolean

	read output: boolean
end

--- Reports whether the input ends with the suffix.
declare extern type StringEndsWith extends Component with
	input: string

	suffix: string

	caseSensitive: boolean

	read output: boolean
end

--- Returns the Unicode index of the first match at or after Start, or -1 when
--- missing.
declare extern type StringFind extends Component with
	input: string

	search: string

	caseSensitive: boolean

	--- Codepoint index to start searching at. Negative indices count from the end.
	start: integer

	read output: integer
end

--- Inserts Inputs A through G into a format string.
declare extern type StringFormatText extends Component with
	formatString: string

	inputA: WireValue

	inputB: WireValue

	inputC: WireValue

	inputD: WireValue

	inputE: WireValue

	inputF: WireValue

	inputG: WireValue

	read output: string
end

--- Counts the Unicode characters in the input.
declare extern type StringLength extends Component with
	input: string

	read output: integer
end

--- Parses whole-number text without decimals or exponents and reports success.
declare extern type StringParseInt extends Component with
	input: string

	read value: integer

	read success: boolean
end

--- Parses numeric text into a decimal number and reports success.
declare extern type StringParseNumber extends Component with
	input: string

	read value: number

	read success: boolean
end

--- Replaces matches from Start onward with Replacement.
declare extern type StringReplace extends Component with
	input: string

	search: string

	replacement: string

	caseSensitive: boolean

	--- Codepoint index to start replacing at. Negative indices count from the end.
	start: integer

	--- Negative means unlimited.
	maxReplacements: integer

	read output: string
end

--- Splits text around a selected occurrence of a delimiter and reports whether it
--- was found.
declare extern type StringSplit extends Component with
	input: string

	delimiter: string

	caseSensitive: boolean

	--- One-based occurrence of the delimiter to split on.
	occurrence: integer

	read left: string

	read right: string

	read found: boolean
end

--- Reports whether the input begins with the prefix.
declare extern type StringStartsWith extends Component with
	input: string

	prefix: string

	caseSensitive: boolean

	read output: boolean
end

--- Extracts a number of Unicode characters starting at an index. Negative starts
--- count from the end.
declare extern type StringSubstring extends Component with
	input: string

	--- Negative values index from the end.
	start: integer

	length: integer

	read output: string
end

--- Converts letters to lowercase.
declare extern type StringToLower extends Component with
	input: string

	read output: string
end

--- Converts letters to uppercase.
declare extern type StringToUpper extends Component with
	input: string

	read output: string
end

--- Removes whitespace from both ends of the input.
declare extern type StringTrim extends Component with
	input: string

	read output: string
end

--- Toggles its wire output value when interacted with.
declare extern type Switch extends Component with
	--- If this component can be interacted with when close by in third person.
	allowNearbyInteraction: boolean

	--- If this component should be hidden for interaction.
	hiddenInteraction: boolean

	--- Message to show on the interaction prompt. If unset, will default to a
	--- localized default for the component.
	promptCustomLabel: string

	--- Whether the switch is switched on.
	read enabled: boolean

	interactSound: OneShotAudio?

	--- Character that last interacted with this brick.
	read character: Character?
end

--- Animated switch variant. Toggles its wire output value when interacted with and
--- swaps its brick model to match its state.
declare extern type AnimatedSwitch extends Switch with
end

--- Outputs a pulse with the hit details when a weapon hits the brick.
declare extern type Target extends Component with
	--- The amount of time that the target turns "On" when shot. Set to 0 for one
	--- tick. The target cannot report new information while it is on.
	onTime: number

	--- Whether the target was just hit and is waiting out its hit timeout.
	read justHit: boolean

	--- How much damage came from the hit.
	read damage: number

	--- Character that just hit the target.
	read characterThatJustHit: Character?

	--- Weapon item type that dealt the hit.
	read weaponThatJustHit: Object?

	--- Custom display name of the weapon that dealt the hit, empty if unset.
	read weaponNameThatJustHit: string
end

--- Destination for teleportation, launching, world math, etc.
declare extern type TeleportDestination extends Component with
end

--- Renders a world-space text label on a chosen face of the brick.
declare extern type TextDisplay extends Component with
	--- The text to display.
	text: string

	--- Font to render with. `nil` uses the default font.
	font: Font?

	--- Wire-fed player or team that exclusively sees the text; empty shows it to
	--- everyone. Server only.
	visibleTo: (Character | Player | Team)?

	--- Spins the text in the plane of the face, in degrees.
	rotation: number

	--- Italic slant in degrees.
	skew: number

	--- Extra horizontal spacing between characters in glyph pixels; negative
	--- tightens.
	kerning: number

	--- Height of one line of text in the world.
	lineHeight: number

	--- Horizontal scale relative to LineHeight.
	widthScale: number

	--- Extra spacing between lines in glyph pixels; negative tightens.
	lineOffset: number

	--- Fractional anchor on the face: X 0=left..1=right, Y 0=top..1=bottom.
	anchor: Vector2

	--- Offset from the anchor point (cm): X = text right, Y = text up, Z = off the
	--- face (negative sinks behind).
	offset: Vector3

	--- Fill color of the text, used when Override Color is on.
	color: ByteColor

	--- Reinterpreted per material: metal gloss, glow intensity, opacity, or recolor
	--- strength.
	materialSlider: number

	--- Width of the shading band in glyph pixels. Rounded uses a fixed width.
	shadingWidth: number

	--- Color of the outline ring, used when Override Outline Color is on.
	outlineColor: ByteColor

	--- Outline thickness in glyph pixels.
	outlineWidth: number

	--- Background fill color behind the text, used when Background and Override
	--- Background Color are on.
	backgroundColor: ByteColor

	--- Extra padding around the text block in glyph pixels when Background is on.
	backgroundPadding: Vector2

	--- Corner radius of the background box in glyph pixels.
	backgroundCornerRadius: number

	--- Edge scuff amplitude in glyph pixels; 0 = clean edges.
	scuffWidth: number

	--- Graffiti only: how far (cm) the decal projects onto surfaces behind the text
	--- plane. Capped at 10 m.
	graffitiDepthLimit: number

	--- Graffiti only: max angle (deg) between a surface normal and the text facing
	--- for it to be painted. 180 = no limit.
	graffitiAngleLimit: number

	--- Graffiti only: draw order for overlapping decals; higher layers paint on
	--- top.
	graffitiLayer: number

	--- Whether the text is shown.
	enabled: boolean

	--- Which face of the brick the text sits on (relative to the brick grid).
	face: Direction

	--- Centers and tilts the text onto sloped faces like wedges.
	alignToWedge: boolean

	--- When false the fill copies the brick color instead of Color.
	overrideColor: boolean

	--- Bold/italic style of the font.
	typeface: TextTypeface

	--- How the text turns toward the camera. Not supported by graffiti.
	billboard: TextFacing

	--- Unlit ignores scene lighting.
	material: TextMaterial

	--- Lit-only bevel/emboss profile applied to the glyphs.
	shading: TextShading

	--- Tilts the shading inward instead of outward.
	flipShading: boolean

	--- Outline mode.
	outline: TextOutline

	--- Keep the glyph's character edge crisp (also the shading bevel against it)
	--- instead of rounding it.
	sharpCorners: boolean

	--- Keep the outline's offset contour sharp instead of rounded.
	sharpOutlines: boolean

	--- When false the outline copies the brick color instead of OutlineColor.
	overrideOutlineColor: boolean

	--- Draw a background box behind the text.
	background: boolean

	--- When false the background copies the brick color instead of BackgroundColor.
	overrideBackgroundColor: boolean

	--- Always draw on top of everything else. Not supported by translucent
	--- materials or graffiti.
	foreground: boolean
end

--- Continuously pushes its parent brick grid along the thruster's facing direction.
declare extern type Thruster extends Component with
	--- Whether the thruster applies force.
	enabled: boolean

	--- Whether unwired vehicle engines can automatically control this thruster.
	discoverable: boolean

	--- Thrust force applied at full throttle.
	force: number

	--- Apply thrust at the grid center of mass or at the thruster location.
	forceApplication: ThrusterForceApplication

	--- Standalone thrust fraction used when no vehicle engine controls this
	--- thruster.
	throttle: number

	--- Deflects the thrust direction off the nozzle axis, in degrees.
	pitch: number

	--- Deflects the thrust direction off the nozzle axis, in degrees.
	yaw: number

	--- Whether to spawn the client-side exhaust glow light.
	spawnLight: boolean
end

--- Flips a persistent boolean value each time an execution pulse arrives.
declare extern type Toggle extends Component with
	read output: boolean

	--- Current state, flipped by each pulse and copied to Output; editable but not
	--- wireable.
	value: boolean

	function Exec(self): ()
end

--- Provides touching and number of touching players as wire output values.
declare extern type Touch extends Component with
	--- Whether the brick is colliding with a player.
	read touching: boolean

	--- Number of people currently colliding with this brick.
	read touchCount: integer

	--- Character that just interacted with this brick.
	read character: Character?

	beginTouchSound: OneShotAudio?

	endTouchSound: OneShotAudio?

	--- Enable collision with players in channel 1.
	collidesWithPlayer1: boolean

	--- Enable collision with players in channel 2.
	collidesWithPlayer2: boolean

	--- Enable collision with players in channel 3.
	collidesWithPlayer3: boolean

	--- Enable collision with players in channel 4.
	collidesWithPlayer4: boolean
end

--- Animated pressure plate variant. Outputs touching state and player count while
--- swapping its brick model when pressed.
declare extern type AnimatedPressurePlate extends Touch with
end

--- Eased tween of Value toward Target over Duration. A new Target restarts from the
--- current value.
declare extern type Tween extends Component with
	--- Value to animate toward. Changing it restarts the tween from the current
	--- value.
	target: WireValue

	--- Current animated value (output).
	read value: WireValue

	--- Time to reach the target (seconds). 0 snaps instantly.
	duration: number

	--- Easing curve family applied across the tween.
	easing: EasingFunction

	--- Easing direction. Ignored when the easing is Linear.
	direction: EasingDirection
end

--- Combines either of two execution inputs into one output.
declare extern type Union extends Component with
	function ExecA(self): ()

	function ExecB(self): ()
end

--- Base of the gates that combine Input A and Input B into one Output.
declare extern type ValueBinaryBase extends Component with
	inputA: WireValue

	inputB: WireValue

	read output: WireValue
end

--- Adds Input A and Input B.
declare extern type MathAdd extends ValueBinaryBase with
end

--- Blends from Input A to Input B. Rotations follow the shortest path.
declare extern type MathBlend extends ValueBinaryBase with
	--- Blend amount from Input A (0) to Input B (1).
	blend: number

	--- Clamp Blend to 0..1.
	clampAlpha: boolean
end

--- Divides Input A by Input B. Dividing by zero outputs 0.
declare extern type MathDivide extends ValueBinaryBase with
end

--- Blends math values from A to B along an easing curve.
declare extern type MathEasing extends ValueBinaryBase with
	--- Progress from Input A (0) to Input B (1).
	blend: number

	--- Curve family applied to Blend before lerping between A and B.
	easing: EasingFunction

	--- Direction of the easing curve. Ignored when the easing is Linear.
	direction: EasingDirection
end

--- Returns the larger of Input A and Input B.
declare extern type MathMax extends ValueBinaryBase with
end

--- Returns the smaller of Input A and Input B. Example: Min(7, 3) outputs 3.
declare extern type MathMin extends ValueBinaryBase with
end

--- Returns the remainder after dividing Input A by Input B. The result keeps A's
--- sign.
declare extern type MathModulo extends ValueBinaryBase with
end

--- Returns a wrapping remainder that follows Input B's direction instead of Input
--- A's sign.
declare extern type MathModuloFloored extends ValueBinaryBase with
end

--- Multiplies Input A by Input B. Quaternions multiply by composition.
declare extern type MathMultiply extends ValueBinaryBase with
end

--- Subtracts Input B from Input A.
declare extern type MathSubtract extends ValueBinaryBase with
end

--- Outputs Input A, or Input B when Select B is true.
declare extern type Select extends ValueBinaryBase with
	selectB: boolean
end

--- Sends Inputs A and B to matching outputs, or swaps them when Swap is true.
declare extern type Swap extends ValueBinaryBase with
	swap: boolean

	read outputB: WireValue
end

--- Base of the gates that turn one Input into one Output.
declare extern type ValueUnaryBase extends Component with
	input: WireValue

	read output: WireValue
end

--- Returns the absolute value of the input. Example: -5 outputs 5.
declare extern type MathAbs extends ValueUnaryBase with
end

--- Limits Input to the Min to Max range. Example: clamping 12 from 0 to 10 outputs
--- 10.
declare extern type MathClamp extends ValueUnaryBase with
	min: WireValue

	max: WireValue
end

--- Reverses the sign of the input.
declare extern type MathNegate extends ValueUnaryBase with
end

--- Outputs -1 for a negative value, 0 for zero, and 1 for a positive value.
declare extern type MathSign extends ValueUnaryBase with
end

--- Stores one wire value.
declare extern type Var extends Component with
	value: WireValue

	--- Reference to this variable, for the Set, Get and Increment Variable gates.
	read varRef: Var
end

declare extern type VecFloatBase extends Component with
	input: Vector3

	read output: number
end

--- The vector's length.
declare extern type VecMagnitude extends VecFloatBase with
end

--- Returns the vector's length squared.
declare extern type VecMagnitudeSquared extends VecFloatBase with
end

declare extern type VecFloatVecBase extends Component with
	input: Vector3

	scalar: number

	read output: Vector3
end

--- Multiplies every vector component by a number.
declare extern type VecScale extends VecFloatVecBase with
end

declare extern type VecVecBase extends Component with
	input: Vector3

	read output: Vector3
end

--- Turns a nonzero vector into a length-1 vector pointing the same way.
declare extern type VecNormalize extends VecVecBase with
end

declare extern type VecVecFloatBase extends Component with
	inputA: Vector3

	inputB: Vector3

	read output: number
end

--- Returns the straight-line distance between two positions.
declare extern type VecDistance extends VecVecFloatBase with
end

--- Returns squared distance between two positions.
declare extern type VecDistanceSquared extends VecVecFloatBase with
end

--- Measures how two vectors align.
declare extern type VecDotProduct extends VecVecFloatBase with
end

declare extern type VecVecVecBase extends Component with
	inputA: Vector3

	inputB: Vector3

	read output: Vector3
end

--- Returns a vector perpendicular to both inputs.
declare extern type VecCrossProduct extends VecVecVecBase with
end

--- Adds configurable ballast mass to a physics brick grid.
declare extern type WeightBrick extends Component with
	mass: number

	massSize: Vector3i

	massOffset: Vector3i
end

--- Drives and steers a vehicle's wheels, thrusters, gyroscopes, and aerodynamic
--- surfaces.
declare extern type WheelEngine extends Component with
	--- Whether the engine can ever be on. With manual control enabled, it is always
	--- on.
	enabled: boolean

	--- Hides this engine's diagnostic labels in the world.
	disableInWorldControlDiagnostics: boolean

	--- Hides warnings about old physical wheel setups for this engine.
	disableOldWheelSetupWarnings: boolean

	--- Whether the manual input properties are read. A seat providing input
	--- overrides them.
	enableManualControl: boolean

	--- Control mode assumed if not controlled by a seat.
	manualControlMode: SeatMode

	--- Controls engine's manual drive, value is clamped -1 -> 1. Drive means how
	--- much it accelerates or reverses.
	manualDrive: number

	--- Controls engine's manual steer, value is clamped -1 -> 1. Self-explanatory,
	--- steers the wheels.
	manualSteer: number

	--- Manual pitch input used in Air mode.
	manualPitch: number

	--- Manual rotational input around the vehicle's forward axis.
	manualRoll: number

	--- Whether the engine brakes.
	manualBrake: boolean

	--- Character to read control input from.
	character: Character?

	--- Automatically control unwired wheels on this vehicle.
	autodiscoverWheels: boolean

	--- Automatically control unwired thrusters on this vehicle.
	autodiscoverThrusters: boolean

	--- Automatically control unwired gyroscopes on this vehicle.
	autodiscoverGyroscopes: boolean

	--- Automatically control unwired aerodynamic surfaces on this vehicle.
	autodiscoverAerodynamicSurfaces: boolean

	--- Adds ballast using the selected mass distribution. Across Vehicle Bounds
	--- adds more rotational inertia than Compact.
	customMass: number

	--- Compact ballast preserves mass with much less rotational inertia. Across
	--- Vehicle Bounds retains the legacy distributed inertia behavior.
	massDistribution: VehicleMassDistribution

	customMassVerticalOffset: number

	--- Speed that the vehicle goes up to max target speed and down to zero target
	--- speed when the forward and back keys are pressed and released. If 0, the
	--- vehicle instantly goes to max speed.
	driveInterpSpeed: number

	--- Speed the engine tries to drive wheels. Ignored while braking, obviously.
	driveSpeed: number

	--- The forward speed where the vehicle engine stops applying plane thrust.
	flightTopSpeed: number

	--- Arcade adds assisted flight controls. Physical relies on thrusters,
	--- gyroscopes, and aerodynamic surfaces.
	flightHandling: VehicleFlightHandling

	--- Lets either Fly Up or Fly Down apply reverse-thruster braking in every
	--- flight mode and assisted braking in Arcade mode. Releasing throttle still
	--- coasts.
	enableAirBraking: boolean

	--- Politely tells lopsided vehicles that weight distribution is merely a
	--- suggestion. Centers mass under aerodynamic surfaces (or this engine) and
	--- gives every rotation axis equal inertia.
	enableMassBalancing: boolean

	--- Scales lift and induced drag of wings and stabilizers.
	liftMultiplier: number

	--- Scales lift and induced drag of vertical surfaces (fins, rudders) as
	--- effective area.
	verticalLiftMultiplier: number

	--- Pitches down without forward thrust when airspeed drops below the estimated
	--- support speed.
	enableGlideTrim: boolean

	--- Maximum automatic nose-down pitch input used to preserve gliding airspeed.
	glideTrimStrength: number

	--- Target gliding speed as a multiple of the estimated level-flight support
	--- speed.
	glideTrimTargetSpeedMultiplier: number

	--- In Physical handling, counter-steers aerodynamic surfaces against pitch,
	--- roll and yaw inertia.
	enableAerodynamicRateDamping: boolean

	--- Time for Physical handling to damp unwanted roll rotation. Lower values damp
	--- more strongly.
	physicalRollDampingResponseTime: number

	--- Time for Physical handling to damp unwanted pitch rotation. Lower values
	--- damp more strongly.
	physicalPitchDampingResponseTime: number

	--- Time for Physical handling to damp unwanted yaw rotation. Lower values damp
	--- more strongly.
	physicalYawDampingResponseTime: number

	--- Scales thrust used for flight.
	thrustMultiplier: number

	--- Percentage of roll input applied as aircraft roll.
	keyboardSteeringRollMix: number

	--- Percentage of roll input applied as aircraft yaw.
	keyboardSteeringYawMix: number

	--- Percentage of yaw input applied as aircraft roll.
	horizontalSteeringRollMix: number

	--- Percentage of yaw input applied as aircraft yaw.
	horizontalSteeringYawMix: number

	--- Target rotation speed around the vehicle's forward axis at full roll input.
	--- Controls both Arcade assistance and aerodynamic surfaces.
	arcadeRollRate: number

	--- Target nose-up or nose-down rotation speed at full pitch input. Controls
	--- both Arcade assistance and aerodynamic surfaces.
	arcadePitchRate: number

	--- Target left or right heading rotation speed at full yaw input. Controls both
	--- Arcade assistance and aerodynamic surfaces.
	arcadeYawRate: number

	--- How quickly Arcade assistance and aerodynamic surfaces drive toward the
	--- target roll, pitch, and yaw rates. Lower values damp more strongly.
	arcadeResponseTime: number

	--- How quickly Arcade air grip removes sideways sliding and assisted air
	--- braking removes forward speed. Lower values produce tighter grip and harder
	--- braking.
	arcadeAirGripResponseTime: number

	--- Maximum acceleration Arcade air grip and assisted air braking can apply, in
	--- g. Zero disables both.
	arcadeMaxLateralAccelerationGs: number

	--- Below this speed, air grip and direct Arcade steering without a gyroscope
	--- are disabled. Aerodynamic surfaces still track the target rates, and
	--- gyroscope steering keeps full strength.
	arcadeAeroAuthorityFadeStartSpeed: number

	--- At this total vehicle speed, air grip and direct Arcade steering without a
	--- gyroscope reach full strength.
	arcadeAeroAuthorityFadeEndSpeed: number

	--- Multiplier applied to drive joint torque when the target speed is faster
	--- than or roughly equal to the speed the vehicle is moving.
	driveAcceleratingPowerMultiplier: number

	--- Multiplier applied to drive joint torque when the user is braking.
	driveBrakingPowerMultiplier: number

	--- Multiplier applied to drive joint torque when the target speed is slower
	--- than the vehicle is moving but the user is not braking. (models the vehicle
	--- "rolling" to a stop)
	driveDampingMultiplier: number

	--- Multiplier applied to steering power.
	steerPowerMultiplier: number

	--- Multiplier applied to each driven wheel's tire friction.
	wheelFrictionMultiplier: number

	--- Steering speed. Set to zero for instant.
	steerInterpSpeed: number

	--- Scales the allowed steer angle down with forward speed. 0 disables it.
	steerLimitSpeedFalloff: number

	--- Max steer angle of the steered wheel farthest from the center of steering;
	--- clamped to [0, 89] at runtime.
	steerLimitDegree: number

	--- How far along the vehicle's steering box (box containing all wheels) the
	--- center of steering is. By default, we put it at the very back of the vehicle
	--- (0). Wheels at the front will full-steer, wheels at the back won't steer at
	--- all. If you'd like, you can bring it to the very front of the vehicle (1).
	--- Wheels at the back will full-steer, wheels at the front won't steer at all.
	centerOfSteering: number

	--- If true, the engine attempts to steer by driving the wheels on either side
	--- of the vehicle at different speeds (i.e. tank controls) This means the
	--- engine won't turn the wheels except to correct heading.
	tankSteering: boolean

	--- Multiplier applied to drive joint speed to tank steer, before it is
	--- multiplied by the steer input. Ignored if tank steering is not in use.
	tankSteerSpeedMultiplier: number

	--- Steering rolls the vehicle back onto its wheels when it is tipped over and
	--- at rest. Turn off to allow flipping.
	autoRight: boolean

	--- Force for the drive when the engine is touching water
	waterDriveForce: number

	--- Rotation force when steering in the water
	waterSteeringForce: number

	--- Audio profile to use.
	audioDescriptor: WheelEngineAudio?

	currentSteer: number

	currentDrive: number

	audioDrive: number

	engineOn: boolean

	--- True when the vehicle has lost at least 25% of its aggregate available lift
	--- to aerodynamic stall.
	read stalling: boolean

	--- The vehicle's current linear speed at this engine.
	read speed: number
end


-- Component

type _In_AerodynamicSurfaceBase = InputPort<AerodynamicSurfaceBase>
type _In_AerodynamicSurface = InputPort<AerodynamicSurface>
type _In_AerodynamicSurfaceVertical = InputPort<AerodynamicSurfaceVertical>
type _In_AttachedZone = InputPort<AttachedZone>
type _Out_AttachedZone = OutputPort<AttachedZone>
type _In_AudioEmitter = InputPort<AudioEmitter>
type _In_BotSpawn = InputPort<BotSpawn>
type _Out_BotSpawn = OutputPort<BotSpawn>
type _In_BrickPropertyChanger = InputPort<BrickPropertyChanger>
type _In_Button = InputPort<Button>
type _Out_Button = OutputPort<Button>
type _In_AnimatedButton = InputPort<AnimatedButton>
type _Out_AnimatedButton = OutputPort<AnimatedButton>
type _In_CheckPoint = InputPort<CheckPoint>
type _In_Damage = InputPort<Damage>
type _In_Draggable = InputPort<Draggable>
type _Out_Draggable = OutputPort<Draggable>
type _In_ExplodeWhenDestroyed = InputPort<ExplodeWhenDestroyed>
type _In_ExplosionSpawner = InputPort<ExplosionSpawner>
type _In_Gyroscope = InputPort<Gyroscope>
type _In_InputSplitter = InputPort<InputSplitter>
type _Out_InputSplitter = OutputPort<InputSplitter>
type _In_Interact = InputPort<Interact>
type _In_JointBearing = InputPort<JointBearing>
type _Out_JointBearing = OutputPort<JointBearing>
type _In_JointBall = InputPort<JointBall>
type _Out_JointBall = OutputPort<JointBall>
type _In_JointInteractiveBearing = InputPort<JointInteractiveBearing>
type _Out_JointInteractiveBearing = OutputPort<JointInteractiveBearing>
type _In_JointMotor = InputPort<JointMotor>
type _Out_JointMotor = OutputPort<JointMotor>
type _In_JointBallMotor = InputPort<JointBallMotor>
type _Out_JointBallMotor = OutputPort<JointBallMotor>
type _In_JointServo = InputPort<JointServo>
type _Out_JointServo = OutputPort<JointServo>
type _In_JointBallServo = InputPort<JointBallServo>
type _Out_JointBallServo = OutputPort<JointBallServo>
type _In_JointSlider = InputPort<JointSlider>
type _Out_JointSlider = OutputPort<JointSlider>
type _In_JointInteractiveSlider = InputPort<JointInteractiveSlider>
type _Out_JointInteractiveSlider = OutputPort<JointInteractiveSlider>
type _In_JointMotorSlider = InputPort<JointMotorSlider>
type _Out_JointMotorSlider = OutputPort<JointMotorSlider>
type _In_JointServoSlider = InputPort<JointServoSlider>
type _Out_JointServoSlider = OutputPort<JointServoSlider>
type _In_JointWheel = InputPort<JointWheel>
type _In_JointBallRigid = InputPort<JointBallRigid>
type _Out_JointBallRigid = OutputPort<JointBallRigid>
type _In_JointRigidBearing = InputPort<JointRigidBearing>
type _Out_JointRigidBearing = OutputPort<JointRigidBearing>
type _In_JointRigidInteractiveBearing = InputPort<JointRigidInteractiveBearing>
type _Out_JointRigidInteractiveBearing = OutputPort<JointRigidInteractiveBearing>
type _In_JointRigidSlider = InputPort<JointRigidSlider>
type _Out_JointRigidSlider = OutputPort<JointRigidSlider>
type _In_JointRigidInteractiveSlider = InputPort<JointRigidInteractiveSlider>
type _Out_JointRigidInteractiveSlider = OutputPort<JointRigidInteractiveSlider>
type _In_JointWheelSuspension = InputPort<JointWheelSuspension>
type _In_PointLight = InputPort<PointLight>
type _In_SpotLight = InputPort<SpotLight>
type _In_OneShotAudioEmitter = InputPort<OneShotAudioEmitter>
type _In_PickupItem = InputPort<PickupItem>
type _Out_PickupItem = OutputPort<PickupItem>
type _In_PickupBrick = InputPort<PickupBrick>
type _Out_PickupBrick = OutputPort<PickupBrick>
type _In_PickupEntity = InputPort<PickupEntity>
type _Out_PickupEntity = OutputPort<PickupEntity>
type _In_PickupPrefab = InputPort<PickupPrefab>
type _Out_PickupPrefab = OutputPort<PickupPrefab>
type _In_PrefabSpawn = InputPort<PrefabSpawn>
type _Out_PrefabSpawn = OutputPort<PrefabSpawn>
type _In_ProjectileSpawner = InputPort<ProjectileSpawner>
type _Out_ProjectileSpawner = OutputPort<ProjectileSpawner>
type _In_RailFollower = InputPort<RailFollower>
type _Out_RailFollower = OutputPort<RailFollower>
type _In_RailFollowerMotor = InputPort<RailFollowerMotor>
type _Out_RailFollowerMotor = OutputPort<RailFollowerMotor>
type _In_RailFollowerRigid = InputPort<RailFollowerRigid>
type _Out_RailFollowerRigid = OutputPort<RailFollowerRigid>
type _In_RailFollowerServo = InputPort<RailFollowerServo>
type _Out_RailFollowerServo = OutputPort<RailFollowerServo>
type _In_RailMount = InputPort<RailMount>
type _Out_RailMount = OutputPort<RailMount>
type _In_RailMountPowered = InputPort<RailMountPowered>
type _Out_RailMountPowered = OutputPort<RailMountPowered>
type _Out_ReadBrick = OutputPort<ReadBrick>
type _In_Rerouter = InputPort<Rerouter>
type _Out_Rerouter = OutputPort<Rerouter>
type _In_Seat = InputPort<Seat>
type _Out_Seat = OutputPort<Seat>
type _In_SpawnPoint = InputPort<SpawnPoint>
type _In_Switch = InputPort<Switch>
type _Out_Switch = OutputPort<Switch>
type _In_AnimatedSwitch = InputPort<AnimatedSwitch>
type _Out_AnimatedSwitch = OutputPort<AnimatedSwitch>
type _In_Target = InputPort<Target>
type _Out_Target = OutputPort<Target>
type _Out_TeleportDestination = OutputPort<TeleportDestination>
type _In_TextDisplay = InputPort<TextDisplay>
type _In_Thruster = InputPort<Thruster>
type _In_Touch = InputPort<Touch>
type _Out_Touch = OutputPort<Touch>
type _In_AnimatedPressurePlate = InputPort<AnimatedPressurePlate>
type _Out_AnimatedPressurePlate = OutputPort<AnimatedPressurePlate>
type _In_WeightBrick = InputPort<WeightBrick>
type _In_WheelEngine = InputPort<WheelEngine>
type _Out_WheelEngine = OutputPort<WheelEngine>

--- The type objects of every component type other than the logic gates, keyed by type name.
declare Component: {
	--- Base for aerodynamic surfaces that apply lift, drag, and steering forces to
	--- a vehicle.
	AerodynamicSurfaceBase: ComponentKind<AerodynamicSurfaceBase, _In_AerodynamicSurfaceBase, OutputPort<AerodynamicSurfaceBase>> & {
		read control: _In_AerodynamicSurfaceBase,
		read deflection: _In_AerodynamicSurfaceBase,
		read discoverable: _In_AerodynamicSurfaceBase,
		read dragCoefficient: _In_AerodynamicSurfaceBase,
		read enabled: _In_AerodynamicSurfaceBase,
		read forceApplication: _In_AerodynamicSurfaceBase,
		read liftCoefficient: _In_AerodynamicSurfaceBase,
		read liftMultiplier: _In_AerodynamicSurfaceBase,
		read maxDeflection: _In_AerodynamicSurfaceBase,
		read role: _In_AerodynamicSurfaceBase,
		read stallAngle: _In_AerodynamicSurfaceBase,
	},

	--- Applies lift and drag in a direction set relative to the brick.
	AerodynamicSurface: ComponentKind<AerodynamicSurface, _In_AerodynamicSurface, OutputPort<AerodynamicSurface>> & {
		read aerodynamicDirection: _In_AerodynamicSurface,
		read control: _In_AerodynamicSurface,
		read deflection: _In_AerodynamicSurface,
		read discoverable: _In_AerodynamicSurface,
		read dragCoefficient: _In_AerodynamicSurface,
		read enabled: _In_AerodynamicSurface,
		read forceApplication: _In_AerodynamicSurface,
		read liftCoefficient: _In_AerodynamicSurface,
		read liftMultiplier: _In_AerodynamicSurface,
		read maxDeflection: _In_AerodynamicSurface,
		read role: _In_AerodynamicSurface,
		read stallAngle: _In_AerodynamicSurface,
	},

	--- A vertical aerodynamic surface (fin or rudder) that stabilizes and steers
	--- yaw.
	AerodynamicSurfaceVertical: ComponentKind<AerodynamicSurfaceVertical, _In_AerodynamicSurfaceVertical, OutputPort<AerodynamicSurfaceVertical>> & {
		read control: _In_AerodynamicSurfaceVertical,
		read deflection: _In_AerodynamicSurfaceVertical,
		read discoverable: _In_AerodynamicSurfaceVertical,
		read dragCoefficient: _In_AerodynamicSurfaceVertical,
		read enabled: _In_AerodynamicSurfaceVertical,
		read forceApplication: _In_AerodynamicSurfaceVertical,
		read liftCoefficient: _In_AerodynamicSurfaceVertical,
		read liftMultiplier: _In_AerodynamicSurfaceVertical,
		read maxDeflection: _In_AerodynamicSurfaceVertical,
		read role: _In_AerodynamicSurfaceVertical,
		read stallAngle: _In_AerodynamicSurfaceVertical,
	},

	--- Defines a box volume attached to a brick that detects occupants, applies
	--- wind or water, or sets build/share rules.
	AttachedZone: ComponentKind<AttachedZone, _In_AttachedZone, _Out_AttachedZone> & {
		read detectEntities: _In_AttachedZone,
		read detectPlayers1: _In_AttachedZone,
		read detectPlayers2: _In_AttachedZone,
		read detectPlayers3: _In_AttachedZone,
		read detectPlayers: _In_AttachedZone,
		read detectProjectiles: _In_AttachedZone,
		read isBuildingZone: _In_AttachedZone,
		read isLooseZone: _In_AttachedZone,
		read isShareZone: _In_AttachedZone,
		read occupantCount: _Out_AttachedZone,
		read occupied: _Out_AttachedZone,
		read tagFilter: _In_AttachedZone,
		read water: _In_AttachedZone,
		read waterAbsorption: _In_AttachedZone,
		read waterFogAmbientColor: _In_AttachedZone,
		read waterFogAmbientScale: _In_AttachedZone,
		read waterFogIntensity: _In_AttachedZone,
		read waterFogScatteringColor: _In_AttachedZone,
		read waterFogScatteringScale: _In_AttachedZone,
		read waterScattering: _In_AttachedZone,
		read zoneEndDistance: _In_AttachedZone,
		read zoneRef: _Out_AttachedZone,
		read zoneStartDistance: _In_AttachedZone,
		read zoneWindForce: _In_AttachedZone,
	},

	--- Makes a brick emit audio with adjustable settings.
	AudioEmitter: ComponentKind<AudioEmitter, _In_AudioEmitter, OutputPort<AudioEmitter>> & {
		read audioDescriptor: _In_AudioEmitter,
		read enabled: _In_AudioEmitter,
		read endTime: _In_AudioEmitter,
		read fadeInTime: _In_AudioEmitter,
		read fadeOutTime: _In_AudioEmitter,
		read focusAzimuth: _In_AudioEmitter,
		read innerRadius: _In_AudioEmitter,
		read maxDistance: _In_AudioEmitter,
		read nonFocusAzimuth: _In_AudioEmitter,
		read nonFocusVolumeAttenuation: _In_AudioEmitter,
		read pitchMultiplier: _In_AudioEmitter,
		read spatialization: _In_AudioEmitter,
		read startTime: _In_AudioEmitter,
		read volumeMultiplier: _In_AudioEmitter,
	},

	--- Spawns an AI bot on top of the brick and respawns it after `respawnTime`
	--- when it dies.
	BotSpawn: ComponentKind<BotSpawn, _In_BotSpawn, _Out_BotSpawn> & {
		read activeBot: _In_BotSpawn,
		read aggroRange: _In_BotSpawn,
		read agression: _In_BotSpawn,
		read attackDamageMultiplier: _In_BotSpawn,
		read attackMovementAmount: _In_BotSpawn,
		read backVision: _In_BotSpawn,
		read botAI: _In_BotSpawn,
		read botName: _In_BotSpawn,
		read botScale: _In_BotSpawn,
		read botWeapon: _In_BotSpawn,
		read canJump: _In_BotSpawn,
		read canTargetBots: _In_BotSpawn,
		read canTargetPlayers: _In_BotSpawn,
		read corpseTimeout: _In_BotSpawn,
		read deleteBot: _In_BotSpawn,
		read distanceToTarget: _Out_BotSpawn,
		read focusCharacter: _Out_BotSpawn,
		read gunSkill: _In_BotSpawn,
		read healthMultiplier: _In_BotSpawn,
		read interactable: _In_BotSpawn,
		read interactingCharacter: _Out_BotSpawn,
		read jumpyness: _In_BotSpawn,
		read moveTarget: _In_BotSpawn,
		read movementAmount: _In_BotSpawn,
		read movementGoalDummy: _In_BotSpawn,
		read movementRandomness: _In_BotSpawn,
		read nearbyInteractable: _In_BotSpawn,
		read onInteracted: _Out_BotSpawn,
		read reactionTime: _In_BotSpawn,
		read respawnTime: _In_BotSpawn,
		read runSpeed: _In_BotSpawn,
		read showNametag: _In_BotSpawn,
		read spawnEnable: _In_BotSpawn,
		read spawnedCharacter: _Out_BotSpawn,
		read teamCollision1: _In_BotSpawn,
		read teamCollision2: _In_BotSpawn,
		read teamCollision3: _In_BotSpawn,
		read teamCollision: _In_BotSpawn,
		read teamCollisionChannel: _In_BotSpawn,
		read visionRaycasting: _In_BotSpawn,
	},

	--- Changes the visibility, collision, or color of its owner brick via wire
	--- inputs.
	BrickPropertyChanger: ComponentKind<BrickPropertyChanger, _In_BrickPropertyChanger, OutputPort<BrickPropertyChanger>> & {
		read collidesWithInteraction: _In_BrickPropertyChanger,
		read collidesWithPhysics: _In_BrickPropertyChanger,
		read collidesWithPlayer1: _In_BrickPropertyChanger,
		read collidesWithPlayer2: _In_BrickPropertyChanger,
		read collidesWithPlayer3: _In_BrickPropertyChanger,
		read collidesWithPlayer4: _In_BrickPropertyChanger,
		read collidesWithWeapons: _In_BrickPropertyChanger,
		read collisionEnabled: _In_BrickPropertyChanger,
		read color: _In_BrickPropertyChanger,
		read material: _In_BrickPropertyChanger,
		read materialAlpha: _In_BrickPropertyChanger,
		read visibility: _In_BrickPropertyChanger,
	},

	--- Outputs whether a player is holding interaction on the brick.
	Button: ComponentKind<Button, _In_Button, _Out_Button> & {
		read allowNearbyInteraction: _In_Button,
		read character: _Out_Button,
		read held: _Out_Button,
		read hiddenInteraction: _In_Button,
		read pressCount: _Out_Button,
		read pressSound: _In_Button,
		read promptCustomLabel: _In_Button,
		read releaseSound: _In_Button,
	},

	--- Animated button variant. Outputs whether a player is holding interaction on
	--- the brick and swaps its brick model while pressed.
	AnimatedButton: ComponentKind<AnimatedButton, _In_AnimatedButton, _Out_AnimatedButton> & {
		read allowNearbyInteraction: _In_AnimatedButton,
		read character: _Out_AnimatedButton,
		read held: _Out_AnimatedButton,
		read hiddenInteraction: _In_AnimatedButton,
		read pressCount: _Out_AnimatedButton,
		read pressSound: _In_AnimatedButton,
		read promptCustomLabel: _In_AnimatedButton,
		read releaseSound: _In_AnimatedButton,
	},

	--- Sets a player's respawn checkpoint when interacted with.
	CheckPoint: ComponentKind<CheckPoint, _In_CheckPoint, OutputPort<CheckPoint>> & {
		read rotatePlayerGravityOnSpawn: _In_CheckPoint,
	},

	--- Damages a player when they collide with this brick.
	Damage: ComponentKind<Damage, _In_Damage, OutputPort<Damage>> & {
		read consoleTag: _In_Damage,
		read damage: _In_Damage,
		read message: _In_Damage,
		read repeatDelay: _In_Damage,
	},

	--- Freezes the mouse look of a player holding interaction on the brick and
	--- outputs their mouse movement.
	Draggable: ComponentKind<Draggable, _In_Draggable, _Out_Draggable> & {
		read allowNearbyInteraction: _In_Draggable,
		read dragAxis: _In_Draggable,
		read held: _Out_Draggable,
		read hiddenInteraction: _In_Draggable,
		read holdingCharacter: _Out_Draggable,
		read movement: _Out_Draggable,
		read movementX: _Out_Draggable,
		read movementY: _Out_Draggable,
		read promptCustomLabel: _In_Draggable,
	},

	--- Triggers the selected projectile type's impact explosion when this brick is
	--- destroyed.
	ExplodeWhenDestroyed: ComponentKind<ExplodeWhenDestroyed, _In_ExplodeWhenDestroyed, OutputPort<ExplodeWhenDestroyed>> & {
		read damageMultiplier: _In_ExplodeWhenDestroyed,
		read delay: _In_ExplodeWhenDestroyed,
		read enabled: _In_ExplodeWhenDestroyed,
		read instigator: _In_ExplodeWhenDestroyed,
		read projectileType: _In_ExplodeWhenDestroyed,
		read scaleMultiplier: _In_ExplodeWhenDestroyed,
		read spawnOffset: _In_ExplodeWhenDestroyed,
	},

	--- Spawns the selected projectile type's normal impact explosion when
	--- triggered.
	ExplosionSpawner: ComponentKind<ExplosionSpawner, _In_ExplosionSpawner, OutputPort<ExplosionSpawner>> & {
		read damageMultiplier: _In_ExplosionSpawner,
		read explode: _In_ExplosionSpawner,
		read instigator: _In_ExplosionSpawner,
		read projectileType: _In_ExplosionSpawner,
		read scaleMultiplier: _In_ExplosionSpawner,
		read spawnOffset: _In_ExplosionSpawner,
	},

	--- Completes a checkpoint course or goal when a player interacts with the
	--- brick.
	GoalPoint: ComponentKind<GoalPoint, InputPort<GoalPoint>, OutputPort<GoalPoint>>,

	--- Drives toward a standalone target axis or a controller-provided world
	--- rotation.
	Gyroscope: ComponentKind<Gyroscope, _In_Gyroscope, OutputPort<Gyroscope>> & {
		read control: _In_Gyroscope,
		read damping: _In_Gyroscope,
		read discoverable: _In_Gyroscope,
		read enabled: _In_Gyroscope,
		read maxForce: _In_Gyroscope,
		read strength: _In_Gyroscope,
		read targetAxis: _In_Gyroscope,
	},

	--- Continuously outputs a player's vehicle movement, steering, and button
	--- inputs over wires.
	InputSplitter: ComponentKind<InputSplitter, _In_InputSplitter, _Out_InputSplitter> & {
		read character: _In_InputSplitter,
		read inputForward: _Out_InputSplitter,
		read inputMouseWheel: _Out_InputSplitter,
		read inputPitch: _Out_InputSplitter,
		read inputRight: _Out_InputSplitter,
		read inputRoll: _Out_InputSplitter,
		read inputUp: _Out_InputSplitter,
		read inputYaw: _Out_InputSplitter,
		read pressedC: _Out_InputSplitter,
		read pressedE: _Out_InputSplitter,
		read pressedLeftMouse: _Out_InputSplitter,
		read pressedQ: _Out_InputSplitter,
		read pressedRightMouse: _Out_InputSplitter,
	},

	--- Shows a message to the player, logs a console tag, and/or plays a sound when
	--- the brick is interacted with.
	Interact: ComponentKind<Interact, _In_Interact, OutputPort<Interact>> & {
		read allowNearbyInteraction: _In_Interact,
		read consoleTag: _In_Interact,
		read hiddenInteraction: _In_Interact,
		read interactSound: _In_Interact,
		read message: _In_Interact,
		read promptCustomLabel: _In_Interact,
	},

	--- A bearing joint.
	JointBearing: ComponentKind<JointBearing, _In_JointBearing, _Out_JointBearing> & {
		read anglesArePercentages: _In_JointBearing,
		read bLimitAngle: _In_JointBearing,
		read connect: _In_JointBearing,
		read currentAngle: _Out_JointBearing,
		read damping: _In_JointBearing,
		read disconnect: _In_JointBearing,
		read limitAngle: _In_JointBearing,
		read reversed: _In_JointBearing,
	},

	--- A ball-and-socket joint that allows the attached entity to spin and swing
	--- freely in all directions.
	JointBall: ComponentKind<JointBall, _In_JointBall, _Out_JointBall> & {
		read anglesArePercentages: _In_JointBall,
		read bLimitAngle: _In_JointBall,
		read connect: _In_JointBall,
		read currentAngle: _Out_JointBall,
		read damping: _In_JointBall,
		read disconnect: _In_JointBall,
		read limitAngle: _In_JointBall,
		read reversed: _In_JointBall,
	},

	--- A bearing players can operate directly by clicking to toggle it open/closed,
	--- or holding interact and dragging the mouse to rotate it.
	JointInteractiveBearing: ComponentKind<JointInteractiveBearing, _In_JointInteractiveBearing, _Out_JointInteractiveBearing> & {
		read anglesArePercentages: _In_JointInteractiveBearing,
		read autoClose: _In_JointInteractiveBearing,
		read autoCloseTime: _In_JointInteractiveBearing,
		read bLimitAngle: _In_JointInteractiveBearing,
		read clickDamping: _In_JointInteractiveBearing,
		read clickDirection: _In_JointInteractiveBearing,
		read clickSpeed: _In_JointInteractiveBearing,
		read closeSound: _In_JointInteractiveBearing,
		read connect: _In_JointInteractiveBearing,
		read currentAngle: _Out_JointInteractiveBearing,
		read damping: _In_JointInteractiveBearing,
		read disconnect: _In_JointInteractiveBearing,
		read dragAxis: _In_JointInteractiveBearing,
		read enabled: _In_JointInteractiveBearing,
		read held: _Out_JointInteractiveBearing,
		read holdingCharacter: _Out_JointInteractiveBearing,
		read limitAngle: _In_JointInteractiveBearing,
		read link: _Out_JointInteractiveBearing,
		read lockedSound: _In_JointInteractiveBearing,
		read openSound: _In_JointInteractiveBearing,
		read power: _In_JointInteractiveBearing,
		read proximityTolerance: _In_JointInteractiveBearing,
		read reversed: _In_JointInteractiveBearing,
		read sensitivity: _In_JointInteractiveBearing,
		read stickOpen: _In_JointInteractiveBearing,
		read stickShut: _In_JointInteractiveBearing,
		read toggled: _Out_JointInteractiveBearing,
	},

	--- A motorized bearing that spins at Speed with the given Power.
	JointMotor: ComponentKind<JointMotor, _In_JointMotor, _Out_JointMotor> & {
		read anglesArePercentages: _In_JointMotor,
		read bLimitAngle: _In_JointMotor,
		read connect: _In_JointMotor,
		read currentAngle: _Out_JointMotor,
		read damping: _In_JointMotor,
		read disconnect: _In_JointMotor,
		read enabled: _In_JointMotor,
		read limitAngle: _In_JointMotor,
		read power: _In_JointMotor,
		read reversed: _In_JointMotor,
		read speed: _In_JointMotor,
	},

	--- A motor on a ball: turns the attached entity about each of the joint's three
	--- axes at a set speed.
	JointBallMotor: ComponentKind<JointBallMotor, _In_JointBallMotor, _Out_JointBallMotor> & {
		read anglesArePercentages: _In_JointBallMotor,
		read bLimitAngle: _In_JointBallMotor,
		read connect: _In_JointBallMotor,
		read currentAngle: _Out_JointBallMotor,
		read damping: _In_JointBallMotor,
		read disconnect: _In_JointBallMotor,
		read enabled: _In_JointBallMotor,
		read limitAngle: _In_JointBallMotor,
		read power: _In_JointBallMotor,
		read reversed: _In_JointBallMotor,
		read speed: _In_JointBallMotor,
		read swingSpeedX: _In_JointBallMotor,
		read swingSpeedY: _In_JointBallMotor,
	},

	--- A bearing that rotates to a target angle.
	JointServo: ComponentKind<JointServo, _In_JointServo, _Out_JointServo> & {
		read activeDamping: _In_JointServo,
		read anglesArePercentages: _In_JointServo,
		read bLimitAngle: _In_JointServo,
		read connect: _In_JointServo,
		read currentAngle: _Out_JointServo,
		read damping: _In_JointServo,
		read disconnect: _In_JointServo,
		read enabled: _In_JointServo,
		read forceLimit: _In_JointServo,
		read limitAngle: _In_JointServo,
		read power: _In_JointServo,
		read reversed: _In_JointServo,
		read stopped: _Out_JointServo,
		read targetAngle: _In_JointServo,
	},

	--- A servo on a ball: turns the attached entity to a rotation about the ball
	--- and holds it there.
	JointBallServo: ComponentKind<JointBallServo, _In_JointBallServo, _Out_JointBallServo> & {
		read activeDamping: _In_JointBallServo,
		read anglesArePercentages: _In_JointBallServo,
		read bLimitAngle: _In_JointBallServo,
		read connect: _In_JointBallServo,
		read currentAngle: _Out_JointBallServo,
		read damping: _In_JointBallServo,
		read disconnect: _In_JointBallServo,
		read enabled: _In_JointBallServo,
		read forceLimit: _In_JointBallServo,
		read limitAngle: _In_JointBallServo,
		read power: _In_JointBallServo,
		read reversed: _In_JointBallServo,
		read stopped: _Out_JointBallServo,
		read targetAngle: _In_JointBallServo,
		read targetRotation: _In_JointBallServo,
	},

	--- The basic slider joint.
	JointSlider: ComponentKind<JointSlider, _In_JointSlider, _Out_JointSlider> & {
		read connect: _In_JointSlider,
		read currentPosition: _Out_JointSlider,
		read damping: _In_JointSlider,
		read disconnect: _In_JointSlider,
		read positionsArePercentages: _In_JointSlider,
		read reversed: _In_JointSlider,
	},

	--- A slider players can operate directly by clicking to move it between ends,
	--- or holding interact and dragging the mouse to slide it.
	JointInteractiveSlider: ComponentKind<JointInteractiveSlider, _In_JointInteractiveSlider, _Out_JointInteractiveSlider> & {
		read autoClose: _In_JointInteractiveSlider,
		read autoCloseTime: _In_JointInteractiveSlider,
		read clickDamping: _In_JointInteractiveSlider,
		read clickSpeed: _In_JointInteractiveSlider,
		read closeSound: _In_JointInteractiveSlider,
		read connect: _In_JointInteractiveSlider,
		read currentPosition: _Out_JointInteractiveSlider,
		read damping: _In_JointInteractiveSlider,
		read disconnect: _In_JointInteractiveSlider,
		read dragAxis: _In_JointInteractiveSlider,
		read enabled: _In_JointInteractiveSlider,
		read held: _Out_JointInteractiveSlider,
		read holdingCharacter: _Out_JointInteractiveSlider,
		read link: _Out_JointInteractiveSlider,
		read lockedSound: _In_JointInteractiveSlider,
		read openSound: _In_JointInteractiveSlider,
		read positionsArePercentages: _In_JointInteractiveSlider,
		read power: _In_JointInteractiveSlider,
		read proximityTolerance: _In_JointInteractiveSlider,
		read reversed: _In_JointInteractiveSlider,
		read sensitivity: _In_JointInteractiveSlider,
		read stickOpen: _In_JointInteractiveSlider,
		read stickShut: _In_JointInteractiveSlider,
		read toggled: _Out_JointInteractiveSlider,
	},

	--- Slider with a velocity target.
	JointMotorSlider: ComponentKind<JointMotorSlider, _In_JointMotorSlider, _Out_JointMotorSlider> & {
		read connect: _In_JointMotorSlider,
		read currentPosition: _Out_JointMotorSlider,
		read damping: _In_JointMotorSlider,
		read disconnect: _In_JointMotorSlider,
		read enabled: _In_JointMotorSlider,
		read positionsArePercentages: _In_JointMotorSlider,
		read power: _In_JointMotorSlider,
		read reversed: _In_JointMotorSlider,
		read speed: _In_JointMotorSlider,
	},

	--- Slider with a position target.
	JointServoSlider: ComponentKind<JointServoSlider, _In_JointServoSlider, _Out_JointServoSlider> & {
		read connect: _In_JointServoSlider,
		read currentPosition: _Out_JointServoSlider,
		read damping: _In_JointServoSlider,
		read disconnect: _In_JointServoSlider,
		read enabled: _In_JointServoSlider,
		read exponent: _In_JointServoSlider,
		read positionsArePercentages: _In_JointServoSlider,
		read power: _In_JointServoSlider,
		read reversed: _In_JointServoSlider,
		read stopped: _Out_JointServoSlider,
		read targetPosition: _In_JointServoSlider,
		read topSpeed: _In_JointServoSlider,
	},

	--- A wheel joint. Spaces the placed wheel apart from the joint with steering
	--- and suspension.
	JointWheel: ComponentKind<JointWheel, _In_JointWheel, OutputPort<JointWheel>> & {
		read allowEngineSteerCorrect: _In_JointWheel,
		read canBrake: _In_JointWheel,
		read connect: _In_JointWheel,
		read control: _In_JointWheel,
		read damping: _In_JointWheel,
		read disconnect: _In_JointWheel,
		read discoverable: _In_JointWheel,
		read drivePower: _In_JointWheel,
		read driveSpeed: _In_JointWheel,
		read driveWhenNotAttachedToEngine: _In_JointWheel,
		read enabled: _In_JointWheel,
		read jointDistance: _In_JointWheel,
		read reversed: _In_JointWheel,
		read steer: _In_JointWheel,
		read steerEnabled: _In_JointWheel,
		read steerLimitDegree: _In_JointWheel,
		read steerPower: _In_JointWheel,
		read suspensionDamping: _In_JointWheel,
		read suspensionEnabled: _In_JointWheel,
		read suspensionStiffness: _In_JointWheel,
	},

	--- A rigid joint on a ball: holds its welded target at an exact rotation about
	--- the ball.
	JointBallRigid: ComponentKind<JointBallRigid, _In_JointBallRigid, _Out_JointBallRigid> & {
		read connect: _In_JointBallRigid,
		read disconnect: _In_JointBallRigid,
		read interpMode: _In_JointBallRigid,
		read smoothTime: _In_JointBallRigid,
		read stopped: _Out_JointBallRigid,
		read targetRotation: _In_JointBallRigid,
		read topSpeed: _In_JointBallRigid,
		read welded: _Out_JointBallRigid,
	},

	--- A rigid bearing that turns its welded target to Target Angle. Collisions
	--- cannot push it off that angle.
	JointRigidBearing: ComponentKind<JointRigidBearing, _In_JointRigidBearing, _Out_JointRigidBearing> & {
		read anglesArePercentages: _In_JointRigidBearing,
		read connect: _In_JointRigidBearing,
		read currentAngle: _Out_JointRigidBearing,
		read disconnect: _In_JointRigidBearing,
		read interpMode: _In_JointRigidBearing,
		read reversed: _In_JointRigidBearing,
		read smoothTime: _In_JointRigidBearing,
		read stopped: _Out_JointRigidBearing,
		read targetAngle: _In_JointRigidBearing,
		read topSpeed: _In_JointRigidBearing,
		read welded: _Out_JointRigidBearing,
	},

	--- A rigid bearing a player clicks open and shut: it sets its own Target Angle,
	--- and nothing can push it off that angle.
	JointRigidInteractiveBearing: ComponentKind<JointRigidInteractiveBearing, _In_JointRigidInteractiveBearing, _Out_JointRigidInteractiveBearing> & {
		read anglesArePercentages: _In_JointRigidInteractiveBearing,
		read autoClose: _In_JointRigidInteractiveBearing,
		read autoCloseTime: _In_JointRigidInteractiveBearing,
		read clickDirection: _In_JointRigidInteractiveBearing,
		read closeSound: _In_JointRigidInteractiveBearing,
		read connect: _In_JointRigidInteractiveBearing,
		read currentAngle: _Out_JointRigidInteractiveBearing,
		read disconnect: _In_JointRigidInteractiveBearing,
		read enabled: _In_JointRigidInteractiveBearing,
		read interpMode: _In_JointRigidInteractiveBearing,
		read link: _Out_JointRigidInteractiveBearing,
		read lockedSound: _In_JointRigidInteractiveBearing,
		read openAngle: _In_JointRigidInteractiveBearing,
		read openSound: _In_JointRigidInteractiveBearing,
		read proximityTolerance: _In_JointRigidInteractiveBearing,
		read reversed: _In_JointRigidInteractiveBearing,
		read smoothTime: _In_JointRigidInteractiveBearing,
		read stopped: _Out_JointRigidInteractiveBearing,
		read targetAngle: _In_JointRigidInteractiveBearing,
		read toggled: _Out_JointRigidInteractiveBearing,
		read topSpeed: _In_JointRigidInteractiveBearing,
		read welded: _Out_JointRigidInteractiveBearing,
	},

	--- A rigid slider that moves its welded target to Target Position. Collisions
	--- cannot push it off that position.
	JointRigidSlider: ComponentKind<JointRigidSlider, _In_JointRigidSlider, _Out_JointRigidSlider> & {
		read connect: _In_JointRigidSlider,
		read currentPosition: _Out_JointRigidSlider,
		read disconnect: _In_JointRigidSlider,
		read interpMode: _In_JointRigidSlider,
		read positionsArePercentages: _In_JointRigidSlider,
		read reversed: _In_JointRigidSlider,
		read smoothTime: _In_JointRigidSlider,
		read stopped: _Out_JointRigidSlider,
		read targetPosition: _In_JointRigidSlider,
		read topSpeed: _In_JointRigidSlider,
		read welded: _Out_JointRigidSlider,
	},

	--- A rigid slider a player clicks from end to end: it sets its own Target
	--- Position, and nothing can push it off that position.
	JointRigidInteractiveSlider: ComponentKind<JointRigidInteractiveSlider, _In_JointRigidInteractiveSlider, _Out_JointRigidInteractiveSlider> & {
		read autoClose: _In_JointRigidInteractiveSlider,
		read autoCloseTime: _In_JointRigidInteractiveSlider,
		read closeSound: _In_JointRigidInteractiveSlider,
		read connect: _In_JointRigidInteractiveSlider,
		read currentPosition: _Out_JointRigidInteractiveSlider,
		read disconnect: _In_JointRigidInteractiveSlider,
		read enabled: _In_JointRigidInteractiveSlider,
		read interpMode: _In_JointRigidInteractiveSlider,
		read link: _Out_JointRigidInteractiveSlider,
		read lockedSound: _In_JointRigidInteractiveSlider,
		read openSound: _In_JointRigidInteractiveSlider,
		read positionsArePercentages: _In_JointRigidInteractiveSlider,
		read proximityTolerance: _In_JointRigidInteractiveSlider,
		read reversed: _In_JointRigidInteractiveSlider,
		read smoothTime: _In_JointRigidInteractiveSlider,
		read stopped: _Out_JointRigidInteractiveSlider,
		read targetPosition: _In_JointRigidInteractiveSlider,
		read toggled: _Out_JointRigidInteractiveSlider,
		read topSpeed: _In_JointRigidInteractiveSlider,
		read welded: _Out_JointRigidInteractiveSlider,
	},

	--- Analytic (raycast) wheel joint. Drives the chassis body with suspension +
	--- tire forces instead of a physics constraint.
	JointWheelSuspension: ComponentKind<JointWheelSuspension, _In_JointWheelSuspension, OutputPort<JointWheelSuspension>> & {
		read allowEngineSteerCorrect: _In_JointWheelSuspension,
		read canBrake: _In_JointWheelSuspension,
		read connect: _In_JointWheelSuspension,
		read control: _In_JointWheelSuspension,
		read damping: _In_JointWheelSuspension,
		read disconnect: _In_JointWheelSuspension,
		read discoverable: _In_JointWheelSuspension,
		read drivePower: _In_JointWheelSuspension,
		read driveSpeed: _In_JointWheelSuspension,
		read driveWhenNotAttachedToEngine: _In_JointWheelSuspension,
		read enabled: _In_JointWheelSuspension,
		read frictionMultiplier: _In_JointWheelSuspension,
		read jointDistance: _In_JointWheelSuspension,
		read reversed: _In_JointWheelSuspension,
		read steer: _In_JointWheelSuspension,
		read steerEnabled: _In_JointWheelSuspension,
		read steerLimitDegree: _In_JointWheelSuspension,
		read steerPower: _In_JointWheelSuspension,
		read suspensionDamping: _In_JointWheelSuspension,
		read suspensionEnabled: _In_JointWheelSuspension,
		read suspensionLength: _In_JointWheelSuspension,
		read suspensionOffset: _In_JointWheelSuspension,
		read suspensionStiffness: _In_JointWheelSuspension,
		read wheelVisible: _In_JointWheelSuspension,
	},

	--- Emits omnidirectional light from a brick.
	PointLight: ComponentKind<PointLight, _In_PointLight, OutputPort<PointLight>> & {
		read brightness: _In_PointLight,
		read castShadows: _In_PointLight,
		read color: _In_PointLight,
		read enabled: _In_PointLight,
		read matchBrickShape: _In_PointLight,
		read radius: _In_PointLight,
		read rayTracingVisibility: _In_PointLight,
		read useBrickColor: _In_PointLight,
	},

	--- Emits a directional cone of light from a brick.
	SpotLight: ComponentKind<SpotLight, _In_SpotLight, OutputPort<SpotLight>> & {
		read brightness: _In_SpotLight,
		read castShadows: _In_SpotLight,
		read color: _In_SpotLight,
		read enabled: _In_SpotLight,
		read innerConeAngle: _In_SpotLight,
		read outerConeAngle: _In_SpotLight,
		read radius: _In_SpotLight,
		read rayTracingVisibility: _In_SpotLight,
		read rotation: _In_SpotLight,
		read useBrickColor: _In_SpotLight,
	},

	--- Plays a one-shot sound from the brick each time Play is triggered.
	OneShotAudioEmitter: ComponentKind<OneShotAudioEmitter, _In_OneShotAudioEmitter, OutputPort<OneShotAudioEmitter>> & {
		read audioDescriptor: _In_OneShotAudioEmitter,
		read enableRepeat: _In_OneShotAudioEmitter,
		read endTime: _In_OneShotAudioEmitter,
		read fadeInTime: _In_OneShotAudioEmitter,
		read fadeOutTime: _In_OneShotAudioEmitter,
		read innerRadius: _In_OneShotAudioEmitter,
		read maxDistance: _In_OneShotAudioEmitter,
		read pitchMultiplier: _In_OneShotAudioEmitter,
		read play: _In_OneShotAudioEmitter,
		read repeatCount: _In_OneShotAudioEmitter,
		read repeatTime: _In_OneShotAudioEmitter,
		read repeatVariance: _In_OneShotAudioEmitter,
		read spatialization: _In_OneShotAudioEmitter,
		read startTime: _In_OneShotAudioEmitter,
		read stop: _In_OneShotAudioEmitter,
		read volumeMultiplier: _In_OneShotAudioEmitter,
	},

	--- Spawns an item or ammo pickup above the brick.
	PickupItem: ComponentKind<PickupItem, _In_PickupItem, _Out_PickupItem> & {
		read damageMultiplier: _In_PickupItem,
		read ignoreOverflow: _In_PickupItem,
		read itemCount: _In_PickupItem,
		read itemNameOverride: _In_PickupItem,
		read overridePickupColors: _In_PickupItem,
		read pickupAnimationAxis: _In_PickupItem,
		read pickupAnimationAxisLocal: _In_PickupItem,
		read pickupAnimationEnabled: _In_PickupItem,
		read pickupAnimationPhase: _In_PickupItem,
		read pickupAutoDisableOnPickup: _In_PickupItem,
		read pickupBobHeight: _In_PickupItem,
		read pickupBobSpeed: _In_PickupItem,
		read pickupClass: _In_PickupItem,
		read pickupEnabled: _In_PickupItem,
		read pickupMinigameResetRespawnDelay: _In_PickupItem,
		read pickupOffsetDirection: _In_PickupItem,
		read pickupOffsetDistance: _In_PickupItem,
		read pickupRespawnOnMinigameReset: _In_PickupItem,
		read pickupRespawnTime: _In_PickupItem,
		read pickupRotation: _In_PickupItem,
		read pickupScale: _In_PickupItem,
		read pickupSpinSpeed: _In_PickupItem,
		read projectileOverride: _In_PickupItem,
		read projectileScaleMultiplier: _In_PickupItem,
		read renderTranslucentWhenDisabled: _In_PickupItem,
		read showPickupEnabled: _Out_PickupItem,
		read stacking: _In_PickupItem,
		read weaponSpeedMultiplier: _In_PickupItem,
	},

	--- Spawns a pickup that grants a stack of bricks.
	PickupBrick: ComponentKind<PickupBrick, _In_PickupBrick, _Out_PickupBrick> & {
		read brickAsset: _In_PickupBrick,
		read count: _In_PickupBrick,
		read ignoreOverflow: _In_PickupBrick,
		read infinite: _In_PickupBrick,
		read offsetDistance: _In_PickupBrick,
		read proceduralSize: _In_PickupBrick,
		read respawnTime: _In_PickupBrick,
		read showPickupEnabled: _Out_PickupBrick,
		read spawnEnabled: _In_PickupBrick,
		read stacking: _In_PickupBrick,
	},

	--- Spawns a pickup that grants a placeable entity.
	PickupEntity: ComponentKind<PickupEntity, _In_PickupEntity, _Out_PickupEntity> & {
		read count: _In_PickupEntity,
		read entityType: _In_PickupEntity,
		read ignoreOverflow: _In_PickupEntity,
		read infinite: _In_PickupEntity,
		read offsetDistance: _In_PickupEntity,
		read respawnTime: _In_PickupEntity,
		read showPickupEnabled: _Out_PickupEntity,
		read spawnEnabled: _In_PickupEntity,
		read stacking: _In_PickupEntity,
	},

	--- Spawns a pickup that adds a prefab to the player's inventory (unlike
	--- `Component.PrefabSpawn`, which spawns the prefab directly in the world).
	PickupPrefab: ComponentKind<PickupPrefab, _In_PickupPrefab, _Out_PickupPrefab> & {
		read count: _In_PickupPrefab,
		read ignoreOverflow: _In_PickupPrefab,
		read infinite: _In_PickupPrefab,
		read offsetDistance: _In_PickupPrefab,
		read respawnTime: _In_PickupPrefab,
		read showPickupEnabled: _Out_PickupPrefab,
		read spawnEnabled: _In_PickupPrefab,
		read stacking: _In_PickupPrefab,
	},

	--- Spawns a prefab at the brick's location when placed or loaded. Respawns the
	--- prefab if all spawned entities are destroyed.
	PrefabSpawn: ComponentKind<PrefabSpawn, _In_PrefabSpawn, _Out_PrefabSpawn> & {
		read clear: _In_PrefabSpawn,
		read respawnTime: _In_PrefabSpawn,
		read spawnEnable: _In_PrefabSpawn,
		read spawnOffset: _In_PrefabSpawn,
		read spawnOffsetRotation: _In_PrefabSpawn,
		read spawnVelocity: _In_PrefabSpawn,
		read spawnedEntity: _Out_PrefabSpawn,
	},

	--- Spawns projectiles in a chosen brick-local direction while the Fire input is
	--- held.
	ProjectileSpawner: ComponentKind<ProjectileSpawner, _In_ProjectileSpawner, _Out_ProjectileSpawner> & {
		read damageMultiplier: _In_ProjectileSpawner,
		read direction: _In_ProjectileSpawner,
		read enabled: _In_ProjectileSpawner,
		read enforceFireRate: _In_ProjectileSpawner,
		read fireRate: _In_ProjectileSpawner,
		read fireSound: _In_ProjectileSpawner,
		read instigator: _In_ProjectileSpawner,
		read numberOfShots: _In_ProjectileSpawner,
		read onFired: _Out_ProjectileSpawner,
		read projectileClass: _In_ProjectileSpawner,
		read scaleMultiplier: _In_ProjectileSpawner,
		read spawnLocation: _In_ProjectileSpawner,
		read spawnMargin: _In_ProjectileSpawner,
		read spawnOffsetBias: _In_ProjectileSpawner,
		read speedMultiplier: _In_ProjectileSpawner,
		read spreadBiasedTowardsCenter: _In_ProjectileSpawner,
		read spreadConeAngle: _In_ProjectileSpawner,
		read targetEntity: _In_ProjectileSpawner,
	},

	--- Slides freely along the rail with physics.
	RailFollower: ComponentKind<RailFollower, _In_RailFollower, _Out_RailFollower> & {
		read attached: _In_RailFollower,
		read branchOverride: _In_RailFollower,
		read connect: _In_RailFollower,
		read currentPosition: _Out_RailFollower,
		read damping: _In_RailFollower,
		read disconnect: _In_RailFollower,
		read freeRotation: _In_RailFollower,
		read resetPosition: _In_RailFollower,
		read rotationDamping: _In_RailFollower,
	},

	--- Drives itself along the rail at a set speed.
	RailFollowerMotor: ComponentKind<RailFollowerMotor, _In_RailFollowerMotor, _Out_RailFollowerMotor> & {
		read attached: _In_RailFollowerMotor,
		read branchOverride: _In_RailFollowerMotor,
		read canDecreaseSpeed: _In_RailFollowerMotor,
		read canIncreaseSpeed: _In_RailFollowerMotor,
		read connect: _In_RailFollowerMotor,
		read control: _In_RailFollowerMotor,
		read currentPosition: _Out_RailFollowerMotor,
		read damping: _In_RailFollowerMotor,
		read disconnect: _In_RailFollowerMotor,
		read enabled: _In_RailFollowerMotor,
		read freeRotation: _In_RailFollowerMotor,
		read power: _In_RailFollowerMotor,
		read resetPosition: _In_RailFollowerMotor,
		read rotationDamping: _In_RailFollowerMotor,
		read speed: _In_RailFollowerMotor,
	},

	--- Carries its grid along the rail at a constant rate and holds it there
	--- exactly.
	RailFollowerRigid: ComponentKind<RailFollowerRigid, _In_RailFollowerRigid, _Out_RailFollowerRigid> & {
		read attached: _In_RailFollowerRigid,
		read branchOverride: _In_RailFollowerRigid,
		read connect: _In_RailFollowerRigid,
		read currentPosition: _Out_RailFollowerRigid,
		read damping: _In_RailFollowerRigid,
		read disconnect: _In_RailFollowerRigid,
		read enabled: _In_RailFollowerRigid,
		read freeRotation: _In_RailFollowerRigid,
		read resetPosition: _In_RailFollowerRigid,
		read rotationDamping: _In_RailFollowerRigid,
		read speed: _In_RailFollowerRigid,
	},

	--- Drives itself along the rail to a target position and holds it there.
	RailFollowerServo: ComponentKind<RailFollowerServo, _In_RailFollowerServo, _Out_RailFollowerServo> & {
		read attached: _In_RailFollowerServo,
		read branchOverride: _In_RailFollowerServo,
		read connect: _In_RailFollowerServo,
		read currentPosition: _Out_RailFollowerServo,
		read damping: _In_RailFollowerServo,
		read disconnect: _In_RailFollowerServo,
		read enabled: _In_RailFollowerServo,
		read exponent: _In_RailFollowerServo,
		read freeRotation: _In_RailFollowerServo,
		read power: _In_RailFollowerServo,
		read resetPosition: _In_RailFollowerServo,
		read rotationDamping: _In_RailFollowerServo,
		read stopped: _Out_RailFollowerServo,
		read targetPosition: _In_RailFollowerServo,
		read topSpeed: _In_RailFollowerServo,
	},

	--- A node of a rail network. Rails are wires between mounts, drawn and collided
	--- as solid rails.
	RailMount: ComponentKind<RailMount, _In_RailMount, _Out_RailMount> & {
		read back: _Out_RailMount,
		read backwardBranch: _In_RailMount,
		read detectionRange: _In_RailMount,
		read forwardBranch: _In_RailMount,
		read front: _Out_RailMount,
		read nearbyEntity: _Out_RailMount,
		read railAngle: _In_RailMount,
		read trainNearby: _Out_RailMount,
	},

	--- A rail mount whose outgoing rails apply forward/reverse drive to any
	--- non-rigid rail followers riding on them.
	RailMountPowered: ComponentKind<RailMountPowered, _In_RailMountPowered, _Out_RailMountPowered> & {
		read back: _Out_RailMountPowered,
		read backwardBranch: _In_RailMountPowered,
		read canDecreaseSpeed: _In_RailMountPowered,
		read canIncreaseSpeed: _In_RailMountPowered,
		read detectionRange: _In_RailMountPowered,
		read enabled: _In_RailMountPowered,
		read forwardBranch: _In_RailMountPowered,
		read front: _Out_RailMountPowered,
		read nearbyEntity: _Out_RailMountPowered,
		read power: _In_RailMountPowered,
		read railAngle: _In_RailMountPowered,
		read speed: _In_RailMountPowered,
		read trainNearby: _Out_RailMountPowered,
	},

	--- Outputs the brick this component is attached to.
	ReadBrick: ComponentKind<ReadBrick, InputPort<ReadBrick>, _Out_ReadBrick> & {
		read brick: _Out_ReadBrick,
	},

	--- Visually reroutes wires without changing values.
	Rerouter: ComponentKind<Rerouter, _In_Rerouter, _Out_Rerouter> & {
		read input: _In_Rerouter,
		read output: _Out_Rerouter,
	},

	--- Bricks the player can sit down on.
	Seat: ComponentKind<Seat, _In_Seat, _Out_Seat> & {
		read airStrafeControl: _In_Seat,
		read allowHeldItems: _In_Seat,
		read allowNearbyInteraction: _In_Seat,
		read cameraOrigin: _In_Seat,
		read cameraOriginOffset: _In_Seat,
		read flightInvertXOverride: _In_Seat,
		read flightInvertYOverride: _In_Seat,
		read flyingGroundControls: _In_Seat,
		read hiddenInteraction: _In_Seat,
		read isOccupied: _Out_Seat,
		read promptCustomLabel: _In_Seat,
		read rollCameraInThirdPerson: _In_Seat,
		read scaleCameraOriginOffsetWithZoom: _In_Seat,
		read seatMode: _In_Seat,
		read sittingCharacter: _Out_Seat,
		read stickyPlaneThrottle: _In_Seat,
		read thirdPersonCameraRotation: _In_Seat,
		read thirdPersonStartingZoom: _In_Seat,
	},

	--- Marks where a disconnected joint's target can connect again.
	Socket: ComponentKind<Socket, InputPort<Socket>, OutputPort<Socket>>,

	--- Marks a brick as a player spawn point.
	SpawnPoint: ComponentKind<SpawnPoint, _In_SpawnPoint, OutputPort<SpawnPoint>> & {
		read enable: _In_SpawnPoint,
		read rotatePlayerGravityOnSpawn: _In_SpawnPoint,
	},

	--- Toggles its wire output value when interacted with.
	Switch: ComponentKind<Switch, _In_Switch, _Out_Switch> & {
		read allowNearbyInteraction: _In_Switch,
		read character: _Out_Switch,
		read enabled: _Out_Switch,
		read hiddenInteraction: _In_Switch,
		read interactSound: _In_Switch,
		read promptCustomLabel: _In_Switch,
	},

	--- Animated switch variant. Toggles its wire output value when interacted with
	--- and swaps its brick model to match its state.
	AnimatedSwitch: ComponentKind<AnimatedSwitch, _In_AnimatedSwitch, _Out_AnimatedSwitch> & {
		read allowNearbyInteraction: _In_AnimatedSwitch,
		read character: _Out_AnimatedSwitch,
		read enabled: _Out_AnimatedSwitch,
		read hiddenInteraction: _In_AnimatedSwitch,
		read interactSound: _In_AnimatedSwitch,
		read promptCustomLabel: _In_AnimatedSwitch,
	},

	--- Outputs a pulse with the hit details when a weapon hits the brick.
	Target: ComponentKind<Target, _In_Target, _Out_Target> & {
		read characterThatJustHit: _Out_Target,
		read damage: _Out_Target,
		read justHit: _Out_Target,
		read onTime: _In_Target,
		read weaponNameThatJustHit: _Out_Target,
		read weaponThatJustHit: _Out_Target,
	},

	--- Destination for teleportation, launching, world math, etc.
	TeleportDestination: ComponentKind<TeleportDestination, InputPort<TeleportDestination>, _Out_TeleportDestination> & {
		read thisDestination: _Out_TeleportDestination,
	},

	--- Renders a world-space text label on a chosen face of the brick.
	TextDisplay: ComponentKind<TextDisplay, _In_TextDisplay, OutputPort<TextDisplay>> & {
		read alignToWedge: _In_TextDisplay,
		read anchor: _In_TextDisplay,
		read background: _In_TextDisplay,
		read backgroundColor: _In_TextDisplay,
		read backgroundCornerRadius: _In_TextDisplay,
		read backgroundPadding: _In_TextDisplay,
		read billboard: _In_TextDisplay,
		read color: _In_TextDisplay,
		read enabled: _In_TextDisplay,
		read face: _In_TextDisplay,
		read flipShading: _In_TextDisplay,
		read font: _In_TextDisplay,
		read foreground: _In_TextDisplay,
		read graffitiAngleLimit: _In_TextDisplay,
		read graffitiDepthLimit: _In_TextDisplay,
		read graffitiLayer: _In_TextDisplay,
		read kerning: _In_TextDisplay,
		read lineHeight: _In_TextDisplay,
		read lineOffset: _In_TextDisplay,
		read material: _In_TextDisplay,
		read materialSlider: _In_TextDisplay,
		read offset: _In_TextDisplay,
		read outline: _In_TextDisplay,
		read outlineColor: _In_TextDisplay,
		read outlineWidth: _In_TextDisplay,
		read overrideBackgroundColor: _In_TextDisplay,
		read overrideColor: _In_TextDisplay,
		read overrideOutlineColor: _In_TextDisplay,
		read rotation: _In_TextDisplay,
		read scuffWidth: _In_TextDisplay,
		read shading: _In_TextDisplay,
		read shadingWidth: _In_TextDisplay,
		read sharpCorners: _In_TextDisplay,
		read sharpOutlines: _In_TextDisplay,
		read skew: _In_TextDisplay,
		read text: _In_TextDisplay,
		read typeface: _In_TextDisplay,
		read visibleTo: _In_TextDisplay,
		read widthScale: _In_TextDisplay,
	},

	--- Continuously pushes its parent brick grid along the thruster's facing
	--- direction.
	Thruster: ComponentKind<Thruster, _In_Thruster, OutputPort<Thruster>> & {
		read control: _In_Thruster,
		read discoverable: _In_Thruster,
		read enabled: _In_Thruster,
		read force: _In_Thruster,
		read forceApplication: _In_Thruster,
		read pitch: _In_Thruster,
		read spawnLight: _In_Thruster,
		read throttle: _In_Thruster,
		read yaw: _In_Thruster,
	},

	--- Provides touching and number of touching players as wire output values.
	Touch: ComponentKind<Touch, _In_Touch, _Out_Touch> & {
		read beginTouchSound: _In_Touch,
		read character: _Out_Touch,
		read collidesWithPlayer1: _In_Touch,
		read collidesWithPlayer2: _In_Touch,
		read collidesWithPlayer3: _In_Touch,
		read collidesWithPlayer4: _In_Touch,
		read endTouchSound: _In_Touch,
		read touchCount: _Out_Touch,
		read touching: _Out_Touch,
	},

	--- Animated pressure plate variant. Outputs touching state and player count
	--- while swapping its brick model when pressed.
	AnimatedPressurePlate: ComponentKind<AnimatedPressurePlate, _In_AnimatedPressurePlate, _Out_AnimatedPressurePlate> & {
		read beginTouchSound: _In_AnimatedPressurePlate,
		read character: _Out_AnimatedPressurePlate,
		read collidesWithPlayer1: _In_AnimatedPressurePlate,
		read collidesWithPlayer2: _In_AnimatedPressurePlate,
		read collidesWithPlayer3: _In_AnimatedPressurePlate,
		read collidesWithPlayer4: _In_AnimatedPressurePlate,
		read endTouchSound: _In_AnimatedPressurePlate,
		read touchCount: _Out_AnimatedPressurePlate,
		read touching: _Out_AnimatedPressurePlate,
	},

	--- Adds configurable ballast mass to a physics brick grid.
	WeightBrick: ComponentKind<WeightBrick, _In_WeightBrick, OutputPort<WeightBrick>> & {
		read mass: _In_WeightBrick,
	},

	--- Drives and steers a vehicle's wheels, thrusters, gyroscopes, and aerodynamic
	--- surfaces.
	WheelEngine: ComponentKind<WheelEngine, _In_WheelEngine, _Out_WheelEngine> & {
		read arcadeAeroAuthorityFadeEndSpeed: _In_WheelEngine,
		read arcadeAeroAuthorityFadeStartSpeed: _In_WheelEngine,
		read arcadeAirGripResponseTime: _In_WheelEngine,
		read arcadeMaxLateralAccelerationGs: _In_WheelEngine,
		read arcadePitchRate: _In_WheelEngine,
		read arcadeResponseTime: _In_WheelEngine,
		read arcadeRollRate: _In_WheelEngine,
		read arcadeYawRate: _In_WheelEngine,
		read audioDescriptor: _In_WheelEngine,
		read audioDrive: _In_WheelEngine,
		read autoRight: _In_WheelEngine,
		read autodiscoverAerodynamicSurfaces: _In_WheelEngine,
		read autodiscoverGyroscopes: _In_WheelEngine,
		read autodiscoverThrusters: _In_WheelEngine,
		read autodiscoverWheels: _In_WheelEngine,
		read centerOfSteering: _In_WheelEngine,
		read character: _In_WheelEngine,
		read control: _Out_WheelEngine,
		read currentDrive: _In_WheelEngine,
		read currentSteer: _In_WheelEngine,
		read customMass: _In_WheelEngine,
		read customMassVerticalOffset: _In_WheelEngine,
		read disableInWorldControlDiagnostics: _In_WheelEngine,
		read disableOldWheelSetupWarnings: _In_WheelEngine,
		read driveAcceleratingPowerMultiplier: _In_WheelEngine,
		read driveBrakingPowerMultiplier: _In_WheelEngine,
		read driveDampingMultiplier: _In_WheelEngine,
		read driveInterpSpeed: _In_WheelEngine,
		read driveSpeed: _In_WheelEngine,
		read enableAerodynamicRateDamping: _In_WheelEngine,
		read enableAirBraking: _In_WheelEngine,
		read enableGlideTrim: _In_WheelEngine,
		read enableManualControl: _In_WheelEngine,
		read enableMassBalancing: _In_WheelEngine,
		read enabled: _In_WheelEngine,
		read engineOn: _In_WheelEngine,
		read flightHandling: _In_WheelEngine,
		read flightTopSpeed: _In_WheelEngine,
		read glideTrimStrength: _In_WheelEngine,
		read glideTrimTargetSpeedMultiplier: _In_WheelEngine,
		read horizontalSteeringRollMix: _In_WheelEngine,
		read horizontalSteeringYawMix: _In_WheelEngine,
		read keyboardSteeringRollMix: _In_WheelEngine,
		read keyboardSteeringYawMix: _In_WheelEngine,
		read liftMultiplier: _In_WheelEngine,
		read manualBrake: _In_WheelEngine,
		read manualControlMode: _In_WheelEngine,
		read manualDrive: _In_WheelEngine,
		read manualPitch: _In_WheelEngine,
		read manualRoll: _In_WheelEngine,
		read manualSteer: _In_WheelEngine,
		read massDistribution: _In_WheelEngine,
		read physicalPitchDampingResponseTime: _In_WheelEngine,
		read physicalRollDampingResponseTime: _In_WheelEngine,
		read physicalYawDampingResponseTime: _In_WheelEngine,
		read speed: _Out_WheelEngine,
		read stalling: _Out_WheelEngine,
		read steerInterpSpeed: _In_WheelEngine,
		read steerLimitDegree: _In_WheelEngine,
		read steerLimitSpeedFalloff: _In_WheelEngine,
		read steerPowerMultiplier: _In_WheelEngine,
		read tankSteerSpeedMultiplier: _In_WheelEngine,
		read tankSteering: _In_WheelEngine,
		read thrustMultiplier: _In_WheelEngine,
		read verticalLiftMultiplier: _In_WheelEngine,
		read waterDriveForce: _In_WheelEngine,
		read waterSteeringForce: _In_WheelEngine,
		read wheelFrictionMultiplier: _In_WheelEngine,
	},
}


-- Gate

type _Out_ArrayVar = OutputPort<ArrayVar>
type _In_AudioReference = InputPort<AudioReference>
type _Out_AudioReference = OutputPort<AudioReference>
type _In_BotAIReference = InputPort<BotAIReference>
type _Out_BotAIReference = OutputPort<BotAIReference>
type _In_BrickAssetReference = InputPort<BrickAssetReference>
type _Out_BrickAssetReference = OutputPort<BrickAssetReference>
type _In_EntityTypeReference = InputPort<EntityTypeReference>
type _Out_EntityTypeReference = OutputPort<EntityTypeReference>
type _In_FontReference = InputPort<FontReference>
type _Out_FontReference = OutputPort<FontReference>
type _In_ItemReference = InputPort<ItemReference>
type _Out_ItemReference = OutputPort<ItemReference>
type _In_MusicReference = InputPort<MusicReference>
type _Out_MusicReference = OutputPort<MusicReference>
type _In_OneShotAudioReference = InputPort<OneShotAudioReference>
type _Out_OneShotAudioReference = OutputPort<OneShotAudioReference>
type _In_ParticleReference = InputPort<ParticleReference>
type _Out_ParticleReference = OutputPort<ParticleReference>
type _In_PickupReference = InputPort<PickupReference>
type _Out_PickupReference = OutputPort<PickupReference>
type _In_ProjectileReference = InputPort<ProjectileReference>
type _Out_ProjectileReference = OutputPort<ProjectileReference>
type _In_WeaponResourceReference = InputPort<WeaponResourceReference>
type _Out_WeaponResourceReference = OutputPort<WeaponResourceReference>
type _In_WheelEngineAudioReference = InputPort<WheelEngineAudioReference>
type _Out_WheelEngineAudioReference = OutputPort<WheelEngineAudioReference>
type _In_CharacterZoneEventEntered = InputPort<CharacterZoneEventEntered>
type _Out_CharacterZoneEventEntered = OutputPort<CharacterZoneEventEntered>
type _In_CharacterZoneEventLeft = InputPort<CharacterZoneEventLeft>
type _Out_CharacterZoneEventLeft = OutputPort<CharacterZoneEventLeft>
type _In_EntityZoneEventEntered = InputPort<EntityZoneEventEntered>
type _Out_EntityZoneEventEntered = OutputPort<EntityZoneEventEntered>
type _In_EntityZoneEventLeft = InputPort<EntityZoneEventLeft>
type _Out_EntityZoneEventLeft = OutputPort<EntityZoneEventLeft>
type _In_ProjectileZoneEventEntered = InputPort<ProjectileZoneEventEntered>
type _Out_ProjectileZoneEventEntered = OutputPort<ProjectileZoneEventEntered>
type _In_ProjectileZoneEventLeft = InputPort<ProjectileZoneEventLeft>
type _Out_ProjectileZoneEventLeft = OutputPort<ProjectileZoneEventLeft>
type _In_ZoneEventBrickChanged = InputPort<ZoneEventBrickChanged>
type _Out_ZoneEventBrickChanged = OutputPort<ZoneEventBrickChanged>
type _In_ZoneEventBrickRemoved = InputPort<ZoneEventBrickRemoved>
type _Out_ZoneEventBrickRemoved = OutputPort<ZoneEventBrickRemoved>
type _In_BitwiseAND = InputPort<BitwiseAND>
type _Out_BitwiseAND = OutputPort<BitwiseAND>
type _In_BitwiseNAND = InputPort<BitwiseNAND>
type _Out_BitwiseNAND = OutputPort<BitwiseNAND>
type _In_BitwiseNOR = InputPort<BitwiseNOR>
type _Out_BitwiseNOR = OutputPort<BitwiseNOR>
type _In_BitwiseOR = InputPort<BitwiseOR>
type _Out_BitwiseOR = OutputPort<BitwiseOR>
type _In_BitwiseShiftLeft = InputPort<BitwiseShiftLeft>
type _Out_BitwiseShiftLeft = OutputPort<BitwiseShiftLeft>
type _In_BitwiseShiftRight = InputPort<BitwiseShiftRight>
type _Out_BitwiseShiftRight = OutputPort<BitwiseShiftRight>
type _In_BitwiseShiftRightLogical = InputPort<BitwiseShiftRightLogical>
type _Out_BitwiseShiftRightLogical = OutputPort<BitwiseShiftRightLogical>
type _In_BitwiseXOR = InputPort<BitwiseXOR>
type _Out_BitwiseXOR = OutputPort<BitwiseXOR>
type _In_BitwiseBitCount = InputPort<BitwiseBitCount>
type _Out_BitwiseBitCount = OutputPort<BitwiseBitCount>
type _In_BitwiseNOT = InputPort<BitwiseNOT>
type _Out_BitwiseNOT = OutputPort<BitwiseNOT>
type _In_Branch = InputPort<Branch>
type _Out_Branch = OutputPort<Branch>
type _In_BufferSeconds = InputPort<BufferSeconds>
type _Out_BufferSeconds = OutputPort<BufferSeconds>
type _In_BufferTicks = InputPort<BufferTicks>
type _Out_BufferTicks = OutputPort<BufferTicks>
type _Out_CallableEntryCountFor = OutputPort<CallableEntryCountFor>
type _Out_CallableEntryForEachArray = OutputPort<CallableEntryForEachArray>
type _Out_CallableEntryForEachMap = OutputPort<CallableEntryForEachMap>
type _Out_CallableEntryFunction = OutputPort<CallableEntryFunction>
type _In_ChangeDetector = InputPort<ChangeDetector>
type _Out_ChangeDetector = OutputPort<ChangeDetector>
type _In_ChangeDetectorExec = InputPort<ChangeDetectorExec>
type _Out_ChangeDetectorExec = OutputPort<ChangeDetectorExec>
type _In_Clock = InputPort<Clock>
type _Out_Clock = OutputPort<Clock>
type _In_ColorBlend = InputPort<ColorBlend>
type _Out_ColorBlend = OutputPort<ColorBlend>
type _In_ColorConvert = InputPort<ColorConvert>
type _Out_ColorConvert = OutputPort<ColorConvert>
type _In_ColorToHex = InputPort<ColorToHex>
type _Out_ColorToHex = OutputPort<ColorToHex>
type _In_CompareEqual = InputPort<CompareEqual>
type _Out_CompareEqual = OutputPort<CompareEqual>
type _In_CompareGreater = InputPort<CompareGreater>
type _Out_CompareGreater = OutputPort<CompareGreater>
type _In_CompareGreaterOrEqual = InputPort<CompareGreaterOrEqual>
type _Out_CompareGreaterOrEqual = OutputPort<CompareGreaterOrEqual>
type _In_CompareLess = InputPort<CompareLess>
type _Out_CompareLess = OutputPort<CompareLess>
type _In_CompareLessOrEqual = InputPort<CompareLessOrEqual>
type _Out_CompareLessOrEqual = OutputPort<CompareLessOrEqual>
type _In_CompareNotEqual = InputPort<CompareNotEqual>
type _Out_CompareNotEqual = OutputPort<CompareNotEqual>
type _In_ContainerChangeDetector = InputPort<ContainerChangeDetector>
type _Out_ContainerChangeDetector = OutputPort<ContainerChangeDetector>
type _In_Convert = InputPort<Convert>
type _Out_Convert = OutputPort<Convert>
type _In_Cycle = InputPort<Cycle>
type _Out_Cycle = OutputPort<Cycle>
type _In_Dampen = InputPort<Dampen>
type _Out_Dampen = OutputPort<Dampen>
type _Out_DeltaTime = OutputPort<DeltaTime>
type _In_DirectionToRotation = InputPort<DirectionToRotation>
type _Out_DirectionToRotation = OutputPort<DirectionToRotation>
type _In_EdgeDetector = InputPort<EdgeDetector>
type _Out_EdgeDetector = OutputPort<EdgeDetector>
type _In_EdgeDetectorExec = InputPort<EdgeDetectorExec>
type _Out_EdgeDetectorExec = OutputPort<EdgeDetectorExec>
type _In_EnumToInteger = InputPort<EnumToInteger>
type _Out_EnumToInteger = OutputPort<EnumToInteger>
type _In_EventChatCommand = InputPort<EventChatCommand>
type _Out_EventChatCommand = OutputPort<EventChatCommand>
type _In_EventCustom = InputPort<EventCustom>
type _Out_EventCustom = OutputPort<EventCustom>
type _In_EventCustomGlobal = InputPort<EventCustomGlobal>
type _Out_EventCustomGlobal = OutputPort<EventCustomGlobal>
type _Out_EventGamemodeCharacterDamaged = OutputPort<EventGamemodeCharacterDamaged>
type _Out_EventGamemodeCharacterDied = OutputPort<EventGamemodeCharacterDied>
type _Out_EventGamemodeCharacterFiredWeapon = OutputPort<EventGamemodeCharacterFiredWeapon>
type _Out_EventGamemodeCharacterSpawned = OutputPort<EventGamemodeCharacterSpawned>
type _Out_EventGamemodeControllerJoined = OutputPort<EventGamemodeControllerJoined>
type _Out_EventGamemodeControllerLeft = OutputPort<EventGamemodeControllerLeft>
type _Out_EventGamemodeControllerJoinedTeam = OutputPort<EventGamemodeControllerJoinedTeam>
type _Out_EventGamemodeControllerLeftTeam = OutputPort<EventGamemodeControllerLeftTeam>
type _Out_EventGamemodeRoundEnd = OutputPort<EventGamemodeRoundEnd>
type _Out_EventGamemodeRoundStart = OutputPort<EventGamemodeRoundStart>
type _Out_EventLoaded = OutputPort<EventLoaded>
type _In_EventWholeGridInteracted = InputPort<EventWholeGridInteracted>
type _Out_EventWholeGridInteracted = OutputPort<EventWholeGridInteracted>
type _Out_EventWholeGridTargeted = OutputPort<EventWholeGridTargeted>
type _In_ArrayVarAppend = InputPort<ArrayVarAppend>
type _Out_ArrayVarAppend = OutputPort<ArrayVarAppend>
type _In_ArrayVarAverage = InputPort<ArrayVarAverage>
type _Out_ArrayVarAverage = OutputPort<ArrayVarAverage>
type _In_ArrayVarClear = InputPort<ArrayVarClear>
type _Out_ArrayVarClear = OutputPort<ArrayVarClear>
type _In_ArrayVarCopyFrom = InputPort<ArrayVarCopyFrom>
type _Out_ArrayVarCopyFrom = OutputPort<ArrayVarCopyFrom>
type _In_ArrayVarFill = InputPort<ArrayVarFill>
type _Out_ArrayVarFill = OutputPort<ArrayVarFill>
type _In_ArrayVarFind = InputPort<ArrayVarFind>
type _Out_ArrayVarFind = OutputPort<ArrayVarFind>
type _In_ArrayVarGet = InputPort<ArrayVarGet>
type _Out_ArrayVarGet = OutputPort<ArrayVarGet>
type _In_ArrayVarGetLength = InputPort<ArrayVarGetLength>
type _Out_ArrayVarGetLength = OutputPort<ArrayVarGetLength>
type _In_ArrayVarInsert = InputPort<ArrayVarInsert>
type _Out_ArrayVarInsert = OutputPort<ArrayVarInsert>
type _In_ArrayVarJoin = InputPort<ArrayVarJoin>
type _Out_ArrayVarJoin = OutputPort<ArrayVarJoin>
type _In_ArrayVarMax = InputPort<ArrayVarMax>
type _Out_ArrayVarMax = OutputPort<ArrayVarMax>
type _In_ArrayVarMin = InputPort<ArrayVarMin>
type _Out_ArrayVarMin = OutputPort<ArrayVarMin>
type _In_ArrayVarPop = InputPort<ArrayVarPop>
type _Out_ArrayVarPop = OutputPort<ArrayVarPop>
type _In_ArrayVarPush = InputPort<ArrayVarPush>
type _Out_ArrayVarPush = OutputPort<ArrayVarPush>
type _In_ArrayVarRemoveAtIndex = InputPort<ArrayVarRemoveAtIndex>
type _Out_ArrayVarRemoveAtIndex = OutputPort<ArrayVarRemoveAtIndex>
type _In_ArrayVarResize = InputPort<ArrayVarResize>
type _Out_ArrayVarResize = OutputPort<ArrayVarResize>
type _In_ArrayVarReverse = InputPort<ArrayVarReverse>
type _Out_ArrayVarReverse = OutputPort<ArrayVarReverse>
type _In_ArrayVarSetAtIndex = InputPort<ArrayVarSetAtIndex>
type _Out_ArrayVarSetAtIndex = OutputPort<ArrayVarSetAtIndex>
type _In_ArrayVarShuffle = InputPort<ArrayVarShuffle>
type _Out_ArrayVarShuffle = OutputPort<ArrayVarShuffle>
type _In_ArrayVarSlice = InputPort<ArrayVarSlice>
type _Out_ArrayVarSlice = OutputPort<ArrayVarSlice>
type _In_ArrayVarSort = InputPort<ArrayVarSort>
type _Out_ArrayVarSort = OutputPort<ArrayVarSort>
type _In_ArrayVarSum = InputPort<ArrayVarSum>
type _Out_ArrayVarSum = OutputPort<ArrayVarSum>
type _In_ArrayVarSwap = InputPort<ArrayVarSwap>
type _Out_ArrayVarSwap = OutputPort<ArrayVarSwap>
type _In_BrickGetComponents = InputPort<BrickGetComponents>
type _Out_BrickGetComponents = OutputPort<BrickGetComponents>
type _In_BrickGetInBox = InputPort<BrickGetInBox>
type _Out_BrickGetInBox = OutputPort<BrickGetInBox>
type _In_GamemodeFillArrayFromPlayers = InputPort<GamemodeFillArrayFromPlayers>
type _Out_GamemodeFillArrayFromPlayers = OutputPort<GamemodeFillArrayFromPlayers>
type _In_GamemodeFillArrayFromTeamMembers = InputPort<GamemodeFillArrayFromTeamMembers>
type _Out_GamemodeFillArrayFromTeamMembers = OutputPort<GamemodeFillArrayFromTeamMembers>
type _In_ZoneGetEntities = InputPort<ZoneGetEntities>
type _Out_ZoneGetEntities = OutputPort<ZoneGetEntities>
type _In_ZoneGetPlayers = InputPort<ZoneGetPlayers>
type _Out_ZoneGetPlayers = OutputPort<ZoneGetPlayers>
type _In_ArrayVarSortMultiple = InputPort<ArrayVarSortMultiple>
type _Out_ArrayVarSortMultiple = OutputPort<ArrayVarSortMultiple>
type _In_BrickDelete = InputPort<BrickDelete>
type _Out_BrickDelete = OutputPort<BrickDelete>
type _In_BrickSetLocalPosition = InputPort<BrickSetLocalPosition>
type _Out_BrickSetLocalPosition = OutputPort<BrickSetLocalPosition>
type _In_BrickSetLocalPositionOrientation = InputPort<BrickSetLocalPositionOrientation>
type _Out_BrickSetLocalPositionOrientation = OutputPort<BrickSetLocalPositionOrientation>
type _In_BrickSetOrientation = InputPort<BrickSetOrientation>
type _Out_BrickSetOrientation = OutputPort<BrickSetOrientation>
type _In_BrickSetSize = InputPort<BrickSetSize>
type _Out_BrickSetSize = OutputPort<BrickSetSize>
type _In_BrickGetAsset = InputPort<BrickGetAsset>
type _Out_BrickGetAsset = OutputPort<BrickGetAsset>
type _In_BrickGetGrid = InputPort<BrickGetGrid>
type _Out_BrickGetGrid = OutputPort<BrickGetGrid>
type _In_BrickGetLocalPosition = InputPort<BrickGetLocalPosition>
type _Out_BrickGetLocalPosition = OutputPort<BrickGetLocalPosition>
type _In_BrickGetLocation = InputPort<BrickGetLocation>
type _Out_BrickGetLocation = OutputPort<BrickGetLocation>
type _In_BrickGetLocationRotation = InputPort<BrickGetLocationRotation>
type _Out_BrickGetLocationRotation = OutputPort<BrickGetLocationRotation>
type _In_BrickGetOrientation = InputPort<BrickGetOrientation>
type _Out_BrickGetOrientation = OutputPort<BrickGetOrientation>
type _In_BrickGetOwner = InputPort<BrickGetOwner>
type _Out_BrickGetOwner = OutputPort<BrickGetOwner>
type _In_BrickGetRotation = InputPort<BrickGetRotation>
type _Out_BrickGetRotation = OutputPort<BrickGetRotation>
type _In_BrickGetSize = InputPort<BrickGetSize>
type _Out_BrickGetSize = OutputPort<BrickGetSize>
type _In_GetBrickProperty = InputPort<GetBrickProperty>
type _Out_GetBrickProperty = OutputPort<GetBrickProperty>
type _In_SetBrickProperty = InputPort<SetBrickProperty>
type _Out_SetBrickProperty = OutputPort<SetBrickProperty>
type _In_BrickGetAtLocalPosition = InputPort<BrickGetAtLocalPosition>
type _Out_BrickGetAtLocalPosition = OutputPort<BrickGetAtLocalPosition>
type _In_BrickPlace = InputPort<BrickPlace>
type _Out_BrickPlace = OutputPort<BrickPlace>
type _In_CallableBreak = InputPort<CallableBreak>
type _Out_CallableBreak = OutputPort<CallableBreak>
type _In_CharacterAddInventoryBrick = InputPort<CharacterAddInventoryBrick>
type _Out_CharacterAddInventoryBrick = OutputPort<CharacterAddInventoryBrick>
type _In_CharacterAddInventoryEntity = InputPort<CharacterAddInventoryEntity>
type _Out_CharacterAddInventoryEntity = OutputPort<CharacterAddInventoryEntity>
type _In_CharacterAddInventoryEntry = InputPort<CharacterAddInventoryEntry>
type _Out_CharacterAddInventoryEntry = OutputPort<CharacterAddInventoryEntry>
type _In_CharacterAddInventoryItem = InputPort<CharacterAddInventoryItem>
type _Out_CharacterAddInventoryItem = OutputPort<CharacterAddInventoryItem>
type _In_CharacterAddInventoryItemAdv = InputPort<CharacterAddInventoryItemAdv>
type _Out_CharacterAddInventoryItemAdv = OutputPort<CharacterAddInventoryItemAdv>
type _In_CharacterGetAim = InputPort<CharacterGetAim>
type _Out_CharacterGetAim = OutputPort<CharacterGetAim>
type _In_CharacterGetAmmo = InputPort<CharacterGetAmmo>
type _Out_CharacterGetAmmo = OutputPort<CharacterGetAmmo>
type _In_CharacterGetCurrentInventorySlot = InputPort<CharacterGetCurrentInventorySlot>
type _Out_CharacterGetCurrentInventorySlot = OutputPort<CharacterGetCurrentInventorySlot>
type _In_CharacterGetDamage = InputPort<CharacterGetDamage>
type _Out_CharacterGetDamage = OutputPort<CharacterGetDamage>
type _In_CharacterGetInventoryEntry = InputPort<CharacterGetInventoryEntry>
type _Out_CharacterGetInventoryEntry = OutputPort<CharacterGetInventoryEntry>
type _In_CharacterGetScale = InputPort<CharacterGetScale>
type _Out_CharacterGetScale = OutputPort<CharacterGetScale>
type _In_CharacterGetWeaponChamberAmmo = InputPort<CharacterGetWeaponChamberAmmo>
type _Out_CharacterGetWeaponChamberAmmo = OutputPort<CharacterGetWeaponChamberAmmo>
type _In_CharacterGrantAmmo = InputPort<CharacterGrantAmmo>
type _Out_CharacterGrantAmmo = OutputPort<CharacterGrantAmmo>
type _In_CharacterIncDamage = InputPort<CharacterIncDamage>
type _Out_CharacterIncDamage = OutputPort<CharacterIncDamage>
type _In_CharacterIncWeaponChamberAmmo = InputPort<CharacterIncWeaponChamberAmmo>
type _Out_CharacterIncWeaponChamberAmmo = OutputPort<CharacterIncWeaponChamberAmmo>
type _In_CharacterSetAmmo = InputPort<CharacterSetAmmo>
type _Out_CharacterSetAmmo = OutputPort<CharacterSetAmmo>
type _In_CharacterSetBotAI = InputPort<CharacterSetBotAI>
type _Out_CharacterSetBotAI = OutputPort<CharacterSetBotAI>
type _In_CharacterSetDamage = InputPort<CharacterSetDamage>
type _Out_CharacterSetDamage = OutputPort<CharacterSetDamage>
type _In_CharacterSetInventoryBrick = InputPort<CharacterSetInventoryBrick>
type _Out_CharacterSetInventoryBrick = OutputPort<CharacterSetInventoryBrick>
type _In_CharacterSetInventoryEntity = InputPort<CharacterSetInventoryEntity>
type _Out_CharacterSetInventoryEntity = OutputPort<CharacterSetInventoryEntity>
type _In_CharacterSetInventoryEntry = InputPort<CharacterSetInventoryEntry>
type _Out_CharacterSetInventoryEntry = OutputPort<CharacterSetInventoryEntry>
type _In_CharacterSetInventoryItem = InputPort<CharacterSetInventoryItem>
type _Out_CharacterSetInventoryItem = OutputPort<CharacterSetInventoryItem>
type _In_CharacterSetInventoryItemAdv = InputPort<CharacterSetInventoryItemAdv>
type _Out_CharacterSetInventoryItemAdv = OutputPort<CharacterSetInventoryItemAdv>
type _In_CharacterSetScale = InputPort<CharacterSetScale>
type _Out_CharacterSetScale = OutputPort<CharacterSetScale>
type _In_CharacterSetTempPermission = InputPort<CharacterSetTempPermission>
type _Out_CharacterSetTempPermission = OutputPort<CharacterSetTempPermission>
type _In_CharacterSetWeaponChamberAmmo = InputPort<CharacterSetWeaponChamberAmmo>
type _Out_CharacterSetWeaponChamberAmmo = OutputPort<CharacterSetWeaponChamberAmmo>
type _In_CharacterShowHint = InputPort<CharacterShowHint>
type _Out_CharacterShowHint = OutputPort<CharacterShowHint>
type _In_CharacterGetFromController = InputPort<CharacterGetFromController>
type _Out_CharacterGetFromController = OutputPort<CharacterGetFromController>
type _In_AddComponent = InputPort<AddComponent>
type _Out_AddComponent = OutputPort<AddComponent>
type _In_GetComponent = InputPort<GetComponent>
type _Out_GetComponent = OutputPort<GetComponent>
type _In_RemoveComponent = InputPort<RemoveComponent>
type _Out_RemoveComponent = OutputPort<RemoveComponent>
type _In_GetComponentProperty = InputPort<GetComponentProperty>
type _Out_GetComponentProperty = OutputPort<GetComponentProperty>
type _In_SetComponentProperty = InputPort<SetComponentProperty>
type _Out_SetComponentProperty = OutputPort<SetComponentProperty>
type _In_ComponentGetBrick = InputPort<ComponentGetBrick>
type _Out_ComponentGetBrick = OutputPort<ComponentGetBrick>
type _In_EntityAddLocationRotation = InputPort<EntityAddLocationRotation>
type _Out_EntityAddLocationRotation = OutputPort<EntityAddLocationRotation>
type _In_EntityAddVelocity = InputPort<EntityAddVelocity>
type _Out_EntityAddVelocity = OutputPort<EntityAddVelocity>
type _In_EntityCopyCustomProperties = InputPort<EntityCopyCustomProperties>
type _Out_EntityCopyCustomProperties = OutputPort<EntityCopyCustomProperties>
type _In_EntityDestroySpawned = InputPort<EntityDestroySpawned>
type _Out_EntityDestroySpawned = OutputPort<EntityDestroySpawned>
type _In_EntityDestroySpawnedPrefab = InputPort<EntityDestroySpawnedPrefab>
type _Out_EntityDestroySpawnedPrefab = OutputPort<EntityDestroySpawnedPrefab>
type _In_EntityGetAngularVelocity = InputPort<EntityGetAngularVelocity>
type _Out_EntityGetAngularVelocity = OutputPort<EntityGetAngularVelocity>
type _In_EntityGetCustomProperty = InputPort<EntityGetCustomProperty>
type _Out_EntityGetCustomProperty = OutputPort<EntityGetCustomProperty>
type _In_EntityGetDropContents = InputPort<EntityGetDropContents>
type _Out_EntityGetDropContents = OutputPort<EntityGetDropContents>
type _In_EntityGetLinearVelocity = InputPort<EntityGetLinearVelocity>
type _Out_EntityGetLinearVelocity = OutputPort<EntityGetLinearVelocity>
type _In_EntityGetLocation = InputPort<EntityGetLocation>
type _Out_EntityGetLocation = OutputPort<EntityGetLocation>
type _In_EntityGetLocationRotation = InputPort<EntityGetLocationRotation>
type _Out_EntityGetLocationRotation = OutputPort<EntityGetLocationRotation>
type _In_EntityGetRotation = InputPort<EntityGetRotation>
type _Out_EntityGetRotation = OutputPort<EntityGetRotation>
type _In_EntityGetSpeed = InputPort<EntityGetSpeed>
type _Out_EntityGetSpeed = OutputPort<EntityGetSpeed>
type _In_EntityGetTag = InputPort<EntityGetTag>
type _Out_EntityGetTag = OutputPort<EntityGetTag>
type _In_EntityGetTeam = InputPort<EntityGetTeam>
type _Out_EntityGetTeam = OutputPort<EntityGetTeam>
type _In_EntityGetVelocity = InputPort<EntityGetVelocity>
type _Out_EntityGetVelocity = OutputPort<EntityGetVelocity>
type _In_EntityGetVelocityAtPoint = InputPort<EntityGetVelocityAtPoint>
type _Out_EntityGetVelocityAtPoint = OutputPort<EntityGetVelocityAtPoint>
type _In_EntityIsFrozen = InputPort<EntityIsFrozen>
type _Out_EntityIsFrozen = OutputPort<EntityIsFrozen>
type _In_EntityPlayAudioAt = InputPort<EntityPlayAudioAt>
type _Out_EntityPlayAudioAt = OutputPort<EntityPlayAudioAt>
type _In_EntityRelativeTeleport = InputPort<EntityRelativeTeleport>
type _Out_EntityRelativeTeleport = OutputPort<EntityRelativeTeleport>
type _In_EntityRemoveCustomProperty = InputPort<EntityRemoveCustomProperty>
type _Out_EntityRemoveCustomProperty = OutputPort<EntityRemoveCustomProperty>
type _In_EntitySetAngularVelocity = InputPort<EntitySetAngularVelocity>
type _Out_EntitySetAngularVelocity = OutputPort<EntitySetAngularVelocity>
type _In_EntitySetCustomProperty = InputPort<EntitySetCustomProperty>
type _Out_EntitySetCustomProperty = OutputPort<EntitySetCustomProperty>
type _In_EntitySetFrozen = InputPort<EntitySetFrozen>
type _Out_EntitySetFrozen = OutputPort<EntitySetFrozen>
type _In_EntitySetGravityDirection = InputPort<EntitySetGravityDirection>
type _Out_EntitySetGravityDirection = OutputPort<EntitySetGravityDirection>
type _In_EntitySetLinearVelocity = InputPort<EntitySetLinearVelocity>
type _Out_EntitySetLinearVelocity = OutputPort<EntitySetLinearVelocity>
type _In_EntitySetLocation = InputPort<EntitySetLocation>
type _Out_EntitySetLocation = OutputPort<EntitySetLocation>
type _In_EntitySetLocationRotation = InputPort<EntitySetLocationRotation>
type _Out_EntitySetLocationRotation = OutputPort<EntitySetLocationRotation>
type _In_EntitySetRotation = InputPort<EntitySetRotation>
type _Out_EntitySetRotation = OutputPort<EntitySetRotation>
type _In_EntitySetTag = InputPort<EntitySetTag>
type _Out_EntitySetTag = OutputPort<EntitySetTag>
type _In_EntitySetTeam = InputPort<EntitySetTeam>
type _Out_EntitySetTeam = OutputPort<EntitySetTeam>
type _In_EntitySetVelocity = InputPort<EntitySetVelocity>
type _Out_EntitySetVelocity = OutputPort<EntitySetVelocity>
type _In_EntitySetVisible = InputPort<EntitySetVisible>
type _Out_EntitySetVisible = OutputPort<EntitySetVisible>
type _In_EntitySetVisibleTo = InputPort<EntitySetVisibleTo>
type _Out_EntitySetVisibleTo = OutputPort<EntitySetVisibleTo>
type _In_EntityTeleport = InputPort<EntityTeleport>
type _Out_EntityTeleport = OutputPort<EntityTeleport>
type _In_GetEnvironmentProperty = InputPort<GetEnvironmentProperty>
type _Out_GetEnvironmentProperty = OutputPort<GetEnvironmentProperty>
type _In_SetEnvironmentProperty = InputPort<SetEnvironmentProperty>
type _Out_SetEnvironmentProperty = OutputPort<SetEnvironmentProperty>
type _In_FindPlayer = InputPort<FindPlayer>
type _Out_FindPlayer = OutputPort<FindPlayer>
type _In_GamemodeBroadcastChatMessage = InputPort<GamemodeBroadcastChatMessage>
type _Out_GamemodeBroadcastChatMessage = OutputPort<GamemodeBroadcastChatMessage>
type _In_GamemodeBroadcastStatusMessage = InputPort<GamemodeBroadcastStatusMessage>
type _Out_GamemodeBroadcastStatusMessage = OutputPort<GamemodeBroadcastStatusMessage>
type _In_GamemodeGetCurrentRound = InputPort<GamemodeGetCurrentRound>
type _Out_GamemodeGetCurrentRound = OutputPort<GamemodeGetCurrentRound>
type _In_GamemodeGetLeaderboardValue = InputPort<GamemodeGetLeaderboardValue>
type _Out_GamemodeGetLeaderboardValue = OutputPort<GamemodeGetLeaderboardValue>
type _In_GamemodeGetTeam = InputPort<GamemodeGetTeam>
type _Out_GamemodeGetTeam = OutputPort<GamemodeGetTeam>
type _In_GamemodeGetTeamByName = InputPort<GamemodeGetTeamByName>
type _Out_GamemodeGetTeamByName = OutputPort<GamemodeGetTeamByName>
type _In_GamemodeGetTeamLeaderboardValue = InputPort<GamemodeGetTeamLeaderboardValue>
type _Out_GamemodeGetTeamLeaderboardValue = OutputPort<GamemodeGetTeamLeaderboardValue>
type _In_GamemodeGetTeamName = InputPort<GamemodeGetTeamName>
type _Out_GamemodeGetTeamName = OutputPort<GamemodeGetTeamName>
type _In_GamemodeIncrementLeaderboardValue = InputPort<GamemodeIncrementLeaderboardValue>
type _Out_GamemodeIncrementLeaderboardValue = OutputPort<GamemodeIncrementLeaderboardValue>
type _In_GamemodeIncrementTeamLeaderboardValue = InputPort<GamemodeIncrementTeamLeaderboardValue>
type _Out_GamemodeIncrementTeamLeaderboardValue = OutputPort<GamemodeIncrementTeamLeaderboardValue>
type _In_GamemodePlayerWins = InputPort<GamemodePlayerWins>
type _Out_GamemodePlayerWins = OutputPort<GamemodePlayerWins>
type _In_GamemodeSetLeaderboardValue = InputPort<GamemodeSetLeaderboardValue>
type _Out_GamemodeSetLeaderboardValue = OutputPort<GamemodeSetLeaderboardValue>
type _In_GamemodeSetTeam = InputPort<GamemodeSetTeam>
type _Out_GamemodeSetTeam = OutputPort<GamemodeSetTeam>
type _In_GamemodeSetTeamLeaderboardValue = InputPort<GamemodeSetTeamLeaderboardValue>
type _Out_GamemodeSetTeamLeaderboardValue = OutputPort<GamemodeSetTeamLeaderboardValue>
type _In_GamemodeSetTeamPinned = InputPort<GamemodeSetTeamPinned>
type _Out_GamemodeSetTeamPinned = OutputPort<GamemodeSetTeamPinned>
type _In_GamemodeTeamWins = InputPort<GamemodeTeamWins>
type _Out_GamemodeTeamWins = OutputPort<GamemodeTeamWins>
type _In_GetInputs = InputPort<GetInputs>
type _Out_GetInputs = OutputPort<GetInputs>
type _In_GetOwnTransform = InputPort<GetOwnTransform>
type _Out_GetOwnTransform = OutputPort<GetOwnTransform>
type _In_MapVarClear = InputPort<MapVarClear>
type _Out_MapVarClear = OutputPort<MapVarClear>
type _In_MapVarCopyFrom = InputPort<MapVarCopyFrom>
type _Out_MapVarCopyFrom = OutputPort<MapVarCopyFrom>
type _In_MapVarGet = InputPort<MapVarGet>
type _Out_MapVarGet = OutputPort<MapVarGet>
type _In_MapVarGetKeys = InputPort<MapVarGetKeys>
type _Out_MapVarGetKeys = OutputPort<MapVarGetKeys>
type _In_MapVarGetLength = InputPort<MapVarGetLength>
type _Out_MapVarGetLength = OutputPort<MapVarGetLength>
type _In_MapVarGetValues = InputPort<MapVarGetValues>
type _Out_MapVarGetValues = OutputPort<MapVarGetValues>
type _In_MapVarHas = InputPort<MapVarHas>
type _Out_MapVarHas = OutputPort<MapVarHas>
type _In_MapVarRemove = InputPort<MapVarRemove>
type _Out_MapVarRemove = OutputPort<MapVarRemove>
type _In_MapVarSet = InputPort<MapVarSet>
type _Out_MapVarSet = OutputPort<MapVarSet>
type _In_PlayClientAudio = InputPort<PlayClientAudio>
type _Out_PlayClientAudio = OutputPort<PlayClientAudio>
type _In_PlayGlobalAudio = InputPort<PlayGlobalAudio>
type _Out_PlayGlobalAudio = OutputPort<PlayGlobalAudio>
type _In_PlayerStateShowMessageBox = InputPort<PlayerStateShowMessageBox>
type _Out_PlayerStateShowMessageBox = OutputPort<PlayerStateShowMessageBox>
type _In_PlayerStateShowOkCancelBox = InputPort<PlayerStateShowOkCancelBox>
type _Out_PlayerStateShowOkCancelBox = OutputPort<PlayerStateShowOkCancelBox>
type _In_PlayerStateShowTextInputBox = InputPort<PlayerStateShowTextInputBox>
type _Out_PlayerStateShowTextInputBox = OutputPort<PlayerStateShowTextInputBox>
type _In_PlayerStateShowYesNoBox = InputPort<PlayerStateShowYesNoBox>
type _Out_PlayerStateShowYesNoBox = OutputPort<PlayerStateShowYesNoBox>
type _In_PlayerStateForceRespawn = InputPort<PlayerStateForceRespawn>
type _Out_PlayerStateForceRespawn = OutputPort<PlayerStateForceRespawn>
type _In_PlayerStateGetDisplayName = InputPort<PlayerStateGetDisplayName>
type _Out_PlayerStateGetDisplayName = OutputPort<PlayerStateGetDisplayName>
type _In_PlayerStateGetUserId = InputPort<PlayerStateGetUserId>
type _Out_PlayerStateGetUserId = OutputPort<PlayerStateGetUserId>
type _In_PlayerStateGetUserName = InputPort<PlayerStateGetUserName>
type _Out_PlayerStateGetUserName = OutputPort<PlayerStateGetUserName>
type _In_PlayerStateHasPermission = InputPort<PlayerStateHasPermission>
type _Out_PlayerStateHasPermission = OutputPort<PlayerStateHasPermission>
type _In_PlayerStateHasRole = InputPort<PlayerStateHasRole>
type _Out_PlayerStateHasRole = OutputPort<PlayerStateHasRole>
type _In_PlayerStateIsTrustedByBrickOwner = InputPort<PlayerStateIsTrustedByBrickOwner>
type _Out_PlayerStateIsTrustedByBrickOwner = OutputPort<PlayerStateIsTrustedByBrickOwner>
type _In_PlayerStateSetCanRespawn = InputPort<PlayerStateSetCanRespawn>
type _Out_PlayerStateSetCanRespawn = OutputPort<PlayerStateSetCanRespawn>
type _In_PlayerStateShowChatMessage = InputPort<PlayerStateShowChatMessage>
type _Out_PlayerStateShowChatMessage = OutputPort<PlayerStateShowChatMessage>
type _In_PlayerStateShowStatusMessage = InputPort<PlayerStateShowStatusMessage>
type _Out_PlayerStateShowStatusMessage = OutputPort<PlayerStateShowStatusMessage>
type _In_PlayerStateDisplayText = InputPort<PlayerStateDisplayText>
type _Out_PlayerStateDisplayText = OutputPort<PlayerStateDisplayText>
type _In_PlayerStateGetFromEntity = InputPort<PlayerStateGetFromEntity>
type _Out_PlayerStateGetFromEntity = OutputPort<PlayerStateGetFromEntity>
type _In_PrefabSpawner = InputPort<PrefabSpawner>
type _Out_PrefabSpawner = OutputPort<PrefabSpawner>
type _In_PrintToConsole = InputPort<PrintToConsole>
type _Out_PrintToConsole = OutputPort<PrintToConsole>
type _In_AddPlayerRule = InputPort<AddPlayerRule>
type _Out_AddPlayerRule = OutputPort<AddPlayerRule>
type _In_GetPlayerRuleProperty = InputPort<GetPlayerRuleProperty>
type _Out_GetPlayerRuleProperty = OutputPort<GetPlayerRuleProperty>
type _In_HasPlayerRule = InputPort<HasPlayerRule>
type _Out_HasPlayerRule = OutputPort<HasPlayerRule>
type _In_RemovePlayerRule = InputPort<RemovePlayerRule>
type _Out_RemovePlayerRule = OutputPort<RemovePlayerRule>
type _In_SetPlayerRuleProperty = InputPort<SetPlayerRuleProperty>
type _Out_SetPlayerRuleProperty = OutputPort<SetPlayerRuleProperty>
type _In_AddTeamRule = InputPort<AddTeamRule>
type _Out_AddTeamRule = OutputPort<AddTeamRule>
type _In_GetTeamRuleProperty = InputPort<GetTeamRuleProperty>
type _Out_GetTeamRuleProperty = OutputPort<GetTeamRuleProperty>
type _In_HasTeamRule = InputPort<HasTeamRule>
type _Out_HasTeamRule = OutputPort<HasTeamRule>
type _In_RemoveTeamRule = InputPort<RemoveTeamRule>
type _Out_RemoveTeamRule = OutputPort<RemoveTeamRule>
type _In_SetTeamRuleProperty = InputPort<SetTeamRuleProperty>
type _Out_SetTeamRuleProperty = OutputPort<SetTeamRuleProperty>
type _In_SpawnExplosion = InputPort<SpawnExplosion>
type _Out_SpawnExplosion = OutputPort<SpawnExplosion>
type _In_SpawnExplosionAt = InputPort<SpawnExplosionAt>
type _Out_SpawnExplosionAt = OutputPort<SpawnExplosionAt>
type _In_Sweep = InputPort<Sweep>
type _Out_Sweep = OutputPort<Sweep>
type _In_SweepSimple = InputPort<SweepSimple>
type _Out_SweepSimple = OutputPort<SweepSimple>
type _In_VarGet = InputPort<VarGet>
type _Out_VarGet = OutputPort<VarGet>
type _In_VarIncrement = InputPort<VarIncrement>
type _Out_VarIncrement = OutputPort<VarIncrement>
type _In_VarSet = InputPort<VarSet>
type _Out_VarSet = OutputPort<VarSet>
type _In_Ceil = InputPort<Ceil>
type _Out_Ceil = OutputPort<Ceil>
type _In_Floor = InputPort<Floor>
type _Out_Floor = OutputPort<Floor>
type _In_MathAcos = InputPort<MathAcos>
type _Out_MathAcos = OutputPort<MathAcos>
type _In_MathAcosh = InputPort<MathAcosh>
type _Out_MathAcosh = OutputPort<MathAcosh>
type _In_MathAsin = InputPort<MathAsin>
type _Out_MathAsin = OutputPort<MathAsin>
type _In_MathAsinh = InputPort<MathAsinh>
type _Out_MathAsinh = OutputPort<MathAsinh>
type _In_MathAtan = InputPort<MathAtan>
type _Out_MathAtan = OutputPort<MathAtan>
type _In_MathAtanh = InputPort<MathAtanh>
type _Out_MathAtanh = OutputPort<MathAtanh>
type _In_MathCos = InputPort<MathCos>
type _Out_MathCos = OutputPort<MathCos>
type _In_MathCosh = InputPort<MathCosh>
type _Out_MathCosh = OutputPort<MathCosh>
type _In_MathDegreesToRadians = InputPort<MathDegreesToRadians>
type _Out_MathDegreesToRadians = OutputPort<MathDegreesToRadians>
type _In_MathExp = InputPort<MathExp>
type _Out_MathExp = OutputPort<MathExp>
type _In_MathLn = InputPort<MathLn>
type _Out_MathLn = OutputPort<MathLn>
type _In_MathRadiansToDegrees = InputPort<MathRadiansToDegrees>
type _Out_MathRadiansToDegrees = OutputPort<MathRadiansToDegrees>
type _In_MathSin = InputPort<MathSin>
type _Out_MathSin = OutputPort<MathSin>
type _In_MathSinh = InputPort<MathSinh>
type _Out_MathSinh = OutputPort<MathSinh>
type _In_MathSqrt = InputPort<MathSqrt>
type _Out_MathSqrt = OutputPort<MathSqrt>
type _In_MathTan = InputPort<MathTan>
type _Out_MathTan = OutputPort<MathTan>
type _In_MathTanh = InputPort<MathTanh>
type _Out_MathTanh = OutputPort<MathTanh>
type _In_Round = InputPort<Round>
type _Out_Round = OutputPort<Round>
type _In_FormatDate = InputPort<FormatDate>
type _Out_FormatDate = OutputPort<FormatDate>
type _In_FunctionCall = InputPort<FunctionCall>
type _Out_FunctionCall = OutputPort<FunctionCall>
type _In_FunctionInput = InputPort<FunctionInput>
type _Out_FunctionInput = OutputPort<FunctionInput>
type _In_FunctionOutput = InputPort<FunctionOutput>
type _In_GamemodeIsBuilderTeam = InputPort<GamemodeIsBuilderTeam>
type _Out_GamemodeIsBuilderTeam = OutputPort<GamemodeIsBuilderTeam>
type _In_GamemodeIsUnaffiliatedTeam = InputPort<GamemodeIsUnaffiliatedTeam>
type _Out_GamemodeIsUnaffiliatedTeam = OutputPort<GamemodeIsUnaffiliatedTeam>
type _Out_GetUnixEpoch = OutputPort<GetUnixEpoch>
type _In_GetValueType = InputPort<GetValueType>
type _Out_GetValueType = OutputPort<GetValueType>
type _In_IntegerToEnum = InputPort<IntegerToEnum>
type _Out_IntegerToEnum = OutputPort<IntegerToEnum>
type _In_InvertRotation = InputPort<InvertRotation>
type _Out_InvertRotation = OutputPort<InvertRotation>
type _In_ItemToPickup = InputPort<ItemToPickup>
type _Out_ItemToPickup = OutputPort<ItemToPickup>
type _In_LogicalAND = InputPort<LogicalAND>
type _Out_LogicalAND = OutputPort<LogicalAND>
type _In_LogicalNAND = InputPort<LogicalNAND>
type _Out_LogicalNAND = OutputPort<LogicalNAND>
type _In_LogicalNOR = InputPort<LogicalNOR>
type _Out_LogicalNOR = OutputPort<LogicalNOR>
type _In_LogicalOR = InputPort<LogicalOR>
type _Out_LogicalOR = OutputPort<LogicalOR>
type _In_LogicalXOR = InputPort<LogicalXOR>
type _Out_LogicalXOR = OutputPort<LogicalXOR>
type _In_LogicalNOT = InputPort<LogicalNOT>
type _Out_LogicalNOT = OutputPort<LogicalNOT>
type _In_MakeColor = InputPort<MakeColor>
type _Out_MakeColor = OutputPort<MakeColor>
type _In_MakeColorHex = InputPort<MakeColorHex>
type _Out_MakeColorHex = OutputPort<MakeColorHex>
type _In_MakeColorSRGB = InputPort<MakeColorSRGB>
type _Out_MakeColorSRGB = OutputPort<MakeColorSRGB>
type _In_MakeQuaternion = InputPort<MakeQuaternion>
type _Out_MakeQuaternion = OutputPort<MakeQuaternion>
type _In_MakeRotation = InputPort<MakeRotation>
type _Out_MakeRotation = OutputPort<MakeRotation>
type _In_MakeVector = InputPort<MakeVector>
type _Out_MakeVector = OutputPort<MakeVector>
type _Out_MapVar = OutputPort<MapVar>
type _In_MathAtan2 = InputPort<MathAtan2>
type _Out_MathAtan2 = OutputPort<MathAtan2>
type _In_MathLogBase = InputPort<MathLogBase>
type _Out_MathLogBase = OutputPort<MathLogBase>
type _In_MathPow = InputPort<MathPow>
type _Out_MathPow = OutputPort<MathPow>
type _In_MicrochipCountFor = InputPort<MicrochipCountFor>
type _Out_MicrochipCountFor = OutputPort<MicrochipCountFor>
type _In_MicrochipForEachArray = InputPort<MicrochipForEachArray>
type _Out_MicrochipForEachArray = OutputPort<MicrochipForEachArray>
type _In_MicrochipForEachMap = InputPort<MicrochipForEachMap>
type _Out_MicrochipForEachMap = OutputPort<MicrochipForEachMap>
type _Out_MicrochipFunctionDefinition = OutputPort<MicrochipFunctionDefinition>
type _In_MicrochipInput = InputPort<MicrochipInput>
type _Out_MicrochipInput = OutputPort<MicrochipInput>
type _In_MicrochipOutput = InputPort<MicrochipOutput>
type _Out_MicrochipOutput = OutputPort<MicrochipOutput>
type _In_NearlyEqual = InputPort<NearlyEqual>
type _Out_NearlyEqual = OutputPort<NearlyEqual>
type _In_QuatAngleBetween = InputPort<QuatAngleBetween>
type _Out_QuatAngleBetween = OutputPort<QuatAngleBetween>
type _In_QuatBetween = InputPort<QuatBetween>
type _Out_QuatBetween = OutputPort<QuatBetween>
type _In_QuatDotProduct = InputPort<QuatDotProduct>
type _Out_QuatDotProduct = OutputPort<QuatDotProduct>
type _In_QuatFromAxisAngle = InputPort<QuatFromAxisAngle>
type _Out_QuatFromAxisAngle = OutputPort<QuatFromAxisAngle>
type _In_QuatSlerp = InputPort<QuatSlerp>
type _Out_QuatSlerp = OutputPort<QuatSlerp>
type _In_QuatToAxisAngle = InputPort<QuatToAxisAngle>
type _Out_QuatToAxisAngle = OutputPort<QuatToAxisAngle>
type _In_QueueSeconds = InputPort<QueueSeconds>
type _Out_QueueSeconds = OutputPort<QueueSeconds>
type _In_QueueTicks = InputPort<QueueTicks>
type _Out_QueueTicks = OutputPort<QueueTicks>
type _In_Random = InputPort<Random>
type _Out_Random = OutputPort<Random>
type _Out_ReadBrickGrid = OutputPort<ReadBrickGrid>
type _In_Remap = InputPort<Remap>
type _Out_Remap = OutputPort<Remap>
type _In_RotateVector = InputPort<RotateVector>
type _Out_RotateVector = OutputPort<RotateVector>
type _In_RotationToDirection = InputPort<RotationToDirection>
type _Out_RotationToDirection = OutputPort<RotationToDirection>
type _In_SendCustomEvent = InputPort<SendCustomEvent>
type _Out_SendCustomEvent = OutputPort<SendCustomEvent>
type _In_SendCustomEventGlobal = InputPort<SendCustomEventGlobal>
type _Out_SendCustomEventGlobal = OutputPort<SendCustomEventGlobal>
type _Out_ServerUptime = OutputPort<ServerUptime>
type _In_SplitColor = InputPort<SplitColor>
type _Out_SplitColor = OutputPort<SplitColor>
type _In_SplitColorSRGB = InputPort<SplitColorSRGB>
type _Out_SplitColorSRGB = OutputPort<SplitColorSRGB>
type _In_SplitQuaternion = InputPort<SplitQuaternion>
type _Out_SplitQuaternion = OutputPort<SplitQuaternion>
type _In_SplitRotation = InputPort<SplitRotation>
type _Out_SplitRotation = OutputPort<SplitRotation>
type _In_SplitVector = InputPort<SplitVector>
type _Out_SplitVector = OutputPort<SplitVector>
type _In_Stopwatch = InputPort<Stopwatch>
type _Out_Stopwatch = OutputPort<Stopwatch>
type _In_StringCharacterToCodepoint = InputPort<StringCharacterToCodepoint>
type _Out_StringCharacterToCodepoint = OutputPort<StringCharacterToCodepoint>
type _In_StringCodepointToCharacter = InputPort<StringCodepointToCharacter>
type _Out_StringCodepointToCharacter = OutputPort<StringCodepointToCharacter>
type _In_StringConcatenate = InputPort<StringConcatenate>
type _Out_StringConcatenate = OutputPort<StringConcatenate>
type _In_StringContains = InputPort<StringContains>
type _Out_StringContains = OutputPort<StringContains>
type _In_StringEndsWith = InputPort<StringEndsWith>
type _Out_StringEndsWith = OutputPort<StringEndsWith>
type _In_StringFind = InputPort<StringFind>
type _Out_StringFind = OutputPort<StringFind>
type _In_StringFormatText = InputPort<StringFormatText>
type _Out_StringFormatText = OutputPort<StringFormatText>
type _In_StringLength = InputPort<StringLength>
type _Out_StringLength = OutputPort<StringLength>
type _In_StringParseInt = InputPort<StringParseInt>
type _Out_StringParseInt = OutputPort<StringParseInt>
type _In_StringParseNumber = InputPort<StringParseNumber>
type _Out_StringParseNumber = OutputPort<StringParseNumber>
type _In_StringReplace = InputPort<StringReplace>
type _Out_StringReplace = OutputPort<StringReplace>
type _In_StringSplit = InputPort<StringSplit>
type _Out_StringSplit = OutputPort<StringSplit>
type _In_StringStartsWith = InputPort<StringStartsWith>
type _Out_StringStartsWith = OutputPort<StringStartsWith>
type _In_StringSubstring = InputPort<StringSubstring>
type _Out_StringSubstring = OutputPort<StringSubstring>
type _In_StringToLower = InputPort<StringToLower>
type _Out_StringToLower = OutputPort<StringToLower>
type _In_StringToUpper = InputPort<StringToUpper>
type _Out_StringToUpper = OutputPort<StringToUpper>
type _In_StringTrim = InputPort<StringTrim>
type _Out_StringTrim = OutputPort<StringTrim>
type _In_Toggle = InputPort<Toggle>
type _Out_Toggle = OutputPort<Toggle>
type _In_Tween = InputPort<Tween>
type _Out_Tween = OutputPort<Tween>
type _In_Union = InputPort<Union>
type _Out_Union = OutputPort<Union>
type _In_MathAdd = InputPort<MathAdd>
type _Out_MathAdd = OutputPort<MathAdd>
type _In_MathBlend = InputPort<MathBlend>
type _Out_MathBlend = OutputPort<MathBlend>
type _In_MathDivide = InputPort<MathDivide>
type _Out_MathDivide = OutputPort<MathDivide>
type _In_MathEasing = InputPort<MathEasing>
type _Out_MathEasing = OutputPort<MathEasing>
type _In_MathMax = InputPort<MathMax>
type _Out_MathMax = OutputPort<MathMax>
type _In_MathMin = InputPort<MathMin>
type _Out_MathMin = OutputPort<MathMin>
type _In_MathModulo = InputPort<MathModulo>
type _Out_MathModulo = OutputPort<MathModulo>
type _In_MathModuloFloored = InputPort<MathModuloFloored>
type _Out_MathModuloFloored = OutputPort<MathModuloFloored>
type _In_MathMultiply = InputPort<MathMultiply>
type _Out_MathMultiply = OutputPort<MathMultiply>
type _In_MathSubtract = InputPort<MathSubtract>
type _Out_MathSubtract = OutputPort<MathSubtract>
type _In_Select = InputPort<Select>
type _Out_Select = OutputPort<Select>
type _In_Swap = InputPort<Swap>
type _Out_Swap = OutputPort<Swap>
type _In_MathAbs = InputPort<MathAbs>
type _Out_MathAbs = OutputPort<MathAbs>
type _In_MathClamp = InputPort<MathClamp>
type _Out_MathClamp = OutputPort<MathClamp>
type _In_MathNegate = InputPort<MathNegate>
type _Out_MathNegate = OutputPort<MathNegate>
type _In_MathSign = InputPort<MathSign>
type _Out_MathSign = OutputPort<MathSign>
type _Out_Var = OutputPort<Var>
type _In_VecMagnitude = InputPort<VecMagnitude>
type _Out_VecMagnitude = OutputPort<VecMagnitude>
type _In_VecMagnitudeSquared = InputPort<VecMagnitudeSquared>
type _Out_VecMagnitudeSquared = OutputPort<VecMagnitudeSquared>
type _In_VecScale = InputPort<VecScale>
type _Out_VecScale = OutputPort<VecScale>
type _In_VecNormalize = InputPort<VecNormalize>
type _Out_VecNormalize = OutputPort<VecNormalize>
type _In_VecDistance = InputPort<VecDistance>
type _Out_VecDistance = OutputPort<VecDistance>
type _In_VecDistanceSquared = InputPort<VecDistanceSquared>
type _Out_VecDistanceSquared = OutputPort<VecDistanceSquared>
type _In_VecDotProduct = InputPort<VecDotProduct>
type _Out_VecDotProduct = OutputPort<VecDotProduct>
type _In_VecCrossProduct = InputPort<VecCrossProduct>
type _Out_VecCrossProduct = OutputPort<VecCrossProduct>

--- The logic gates' type objects, keyed by type name.
declare Gate: {
	--- Stores an ordered list of values and provides an Array Var Ref for array
	--- gates.
	ArrayVar: ComponentKind<ArrayVar, InputPort<ArrayVar>, _Out_ArrayVar> & {
		read arrayVarRef: _Out_ArrayVar,
	},

	--- Outputs the selected looping audio track.
	AudioReference: ComponentKind<AudioReference, _In_AudioReference, _Out_AudioReference> & {
		read asset: _In_AudioReference,
		read value: _Out_AudioReference,
	},

	--- Outputs the selected bot AI type as a reference. Connect it to a Bot Spawn
	--- or Set Bot AI gate.
	BotAIReference: ComponentKind<BotAIReference, _In_BotAIReference, _Out_BotAIReference> & {
		read asset: _In_BotAIReference,
		read value: _Out_BotAIReference,
	},

	--- Outputs the selected brick asset as a reference. Connect it to gates that
	--- choose a brick type.
	BrickAssetReference: ComponentKind<BrickAssetReference, _In_BrickAssetReference, _Out_BrickAssetReference> & {
		read asset: _In_BrickAssetReference,
		read value: _Out_BrickAssetReference,
	},

	--- Outputs the selected entity type as a reference. Connect it to entity gates.
	EntityTypeReference: ComponentKind<EntityTypeReference, _In_EntityTypeReference, _Out_EntityTypeReference> & {
		read asset: _In_EntityTypeReference,
		read value: _Out_EntityTypeReference,
	},

	--- Outputs the selected font.
	FontReference: ComponentKind<FontReference, _In_FontReference, _Out_FontReference> & {
		read asset: _In_FontReference,
		read value: _Out_FontReference,
	},

	--- Outputs the selected item type as a reference. Connect it to inventory or
	--- equipment gates.
	ItemReference: ComponentKind<ItemReference, _In_ItemReference, _Out_ItemReference> & {
		read asset: _In_ItemReference,
		read value: _Out_ItemReference,
	},

	--- Outputs the selected music track as a reference. Connect it to Set Player
	--- Rule Property for the Music rule.
	MusicReference: ComponentKind<MusicReference, _In_MusicReference, _Out_MusicReference> & {
		read asset: _In_MusicReference,
		read value: _Out_MusicReference,
	},

	--- Outputs the selected one-shot sound.
	OneShotAudioReference: ComponentKind<OneShotAudioReference, _In_OneShotAudioReference, _Out_OneShotAudioReference> & {
		read asset: _In_OneShotAudioReference,
		read value: _Out_OneShotAudioReference,
	},

	--- Outputs the selected particle system.
	ParticleReference: ComponentKind<ParticleReference, _In_ParticleReference, _Out_ParticleReference> & {
		read asset: _In_ParticleReference,
		read value: _Out_ParticleReference,
	},

	--- Outputs the selected pickup type as a reference.
	PickupReference: ComponentKind<PickupReference, _In_PickupReference, _Out_PickupReference> & {
		read asset: _In_PickupReference,
		read value: _Out_PickupReference,
	},

	--- Outputs the selected projectile type as a reference.
	ProjectileReference: ComponentKind<ProjectileReference, _In_ProjectileReference, _Out_ProjectileReference> & {
		read asset: _In_ProjectileReference,
		read value: _Out_ProjectileReference,
	},

	--- Outputs the selected ammo or weapon-resource type for player reserve and
	--- weapon chamber gates.
	WeaponResourceReference: ComponentKind<WeaponResourceReference, _In_WeaponResourceReference, _Out_WeaponResourceReference> & {
		read asset: _In_WeaponResourceReference,
		read value: _Out_WeaponResourceReference,
	},

	--- Outputs the selected wheel-engine sound profile.
	WheelEngineAudioReference: ComponentKind<WheelEngineAudioReference, _In_WheelEngineAudioReference, _Out_WheelEngineAudioReference> & {
		read asset: _In_WheelEngineAudioReference,
		read value: _Out_WheelEngineAudioReference,
	},

	--- Triggers when a character entered the zone.
	CharacterZoneEventEntered: ComponentKind<CharacterZoneEventEntered, _In_CharacterZoneEventEntered, _Out_CharacterZoneEventEntered> & {
		read character: _Out_CharacterZoneEventEntered,
		read collidesWithPlayer1: _In_CharacterZoneEventEntered,
		read collidesWithPlayer2: _In_CharacterZoneEventEntered,
		read collidesWithPlayer3: _In_CharacterZoneEventEntered,
		read collidesWithPlayer4: _In_CharacterZoneEventEntered,
		read exec: _Out_CharacterZoneEventEntered,
		read tagFilter: _In_CharacterZoneEventEntered,
		read zone: _In_CharacterZoneEventEntered,
	},

	--- Triggers when a character left the zone.
	CharacterZoneEventLeft: ComponentKind<CharacterZoneEventLeft, _In_CharacterZoneEventLeft, _Out_CharacterZoneEventLeft> & {
		read character: _Out_CharacterZoneEventLeft,
		read collidesWithPlayer1: _In_CharacterZoneEventLeft,
		read collidesWithPlayer2: _In_CharacterZoneEventLeft,
		read collidesWithPlayer3: _In_CharacterZoneEventLeft,
		read collidesWithPlayer4: _In_CharacterZoneEventLeft,
		read exec: _Out_CharacterZoneEventLeft,
		read tagFilter: _In_CharacterZoneEventLeft,
		read zone: _In_CharacterZoneEventLeft,
	},

	--- Triggers when a non-player entity entered the zone.
	EntityZoneEventEntered: ComponentKind<EntityZoneEventEntered, _In_EntityZoneEventEntered, _Out_EntityZoneEventEntered> & {
		read entity: _Out_EntityZoneEventEntered,
		read exec: _Out_EntityZoneEventEntered,
		read tagFilter: _In_EntityZoneEventEntered,
		read zone: _In_EntityZoneEventEntered,
	},

	--- Triggers when a non-player entity left the zone.
	EntityZoneEventLeft: ComponentKind<EntityZoneEventLeft, _In_EntityZoneEventLeft, _Out_EntityZoneEventLeft> & {
		read entity: _Out_EntityZoneEventLeft,
		read exec: _Out_EntityZoneEventLeft,
		read tagFilter: _In_EntityZoneEventLeft,
		read zone: _In_EntityZoneEventLeft,
	},

	--- Triggers when a weapon projectile entered the zone.
	ProjectileZoneEventEntered: ComponentKind<ProjectileZoneEventEntered, _In_ProjectileZoneEventEntered, _Out_ProjectileZoneEventEntered> & {
		read character: _Out_ProjectileZoneEventEntered,
		read exec: _Out_ProjectileZoneEventEntered,
		read projectile: _Out_ProjectileZoneEventEntered,
		read weapon: _Out_ProjectileZoneEventEntered,
		read weaponName: _Out_ProjectileZoneEventEntered,
		read zone: _In_ProjectileZoneEventEntered,
	},

	--- Triggers when a weapon projectile left the zone.
	ProjectileZoneEventLeft: ComponentKind<ProjectileZoneEventLeft, _In_ProjectileZoneEventLeft, _Out_ProjectileZoneEventLeft> & {
		read character: _Out_ProjectileZoneEventLeft,
		read exec: _Out_ProjectileZoneEventLeft,
		read projectile: _Out_ProjectileZoneEventLeft,
		read weapon: _Out_ProjectileZoneEventLeft,
		read weaponName: _Out_ProjectileZoneEventLeft,
		read zone: _In_ProjectileZoneEventLeft,
	},

	--- Triggered by any brick change within the zone aside from deletion.
	ZoneEventBrickChanged: ComponentKind<ZoneEventBrickChanged, _In_ZoneEventBrickChanged, _Out_ZoneEventBrickChanged> & {
		read brick: _Out_ZoneEventBrickChanged,
		read character: _Out_ZoneEventBrickChanged,
		read exec: _Out_ZoneEventBrickChanged,
		read zone: _In_ZoneEventBrickChanged,
	},

	--- Triggered when a brick is removed from the zone.
	ZoneEventBrickRemoved: ComponentKind<ZoneEventBrickRemoved, _In_ZoneEventBrickRemoved, _Out_ZoneEventBrickRemoved> & {
		read brick: _Out_ZoneEventBrickRemoved,
		read character: _Out_ZoneEventBrickRemoved,
		read exec: _Out_ZoneEventBrickRemoved,
		read zone: _In_ZoneEventBrickRemoved,
	},

	--- Keeps each bit that is 1 in both inputs. Example: 6 AND 3 outputs 2.
	BitwiseAND: ComponentKind<BitwiseAND, _In_BitwiseAND, _Out_BitwiseAND> & {
		read inputA: _In_BitwiseAND,
		read inputB: _In_BitwiseAND,
		read output: _Out_BitwiseAND,
	},

	--- Flips every bit of the bitwise AND. Example: 6 NAND 3 outputs -3.
	BitwiseNAND: ComponentKind<BitwiseNAND, _In_BitwiseNAND, _Out_BitwiseNAND> & {
		read inputA: _In_BitwiseNAND,
		read inputB: _In_BitwiseNAND,
		read output: _Out_BitwiseNAND,
	},

	--- Flips every bit of the bitwise OR. Example: 6 NOR 3 outputs -8.
	BitwiseNOR: ComponentKind<BitwiseNOR, _In_BitwiseNOR, _Out_BitwiseNOR> & {
		read inputA: _In_BitwiseNOR,
		read inputB: _In_BitwiseNOR,
		read output: _Out_BitwiseNOR,
	},

	--- Keeps each bit that is 1 in either input. Example: 6 OR 3 outputs 7.
	BitwiseOR: ComponentKind<BitwiseOR, _In_BitwiseOR, _Out_BitwiseOR> & {
		read inputA: _In_BitwiseOR,
		read inputB: _In_BitwiseOR,
		read output: _Out_BitwiseOR,
	},

	--- Moves Input A's signed 64-bit bit pattern left by Input B places and fills
	--- the right with zeros. Example: 3 shifted left by 2 outputs 12. Shift amounts
	--- must be from 0 to 63.
	BitwiseShiftLeft: ComponentKind<BitwiseShiftLeft, _In_BitwiseShiftLeft, _Out_BitwiseShiftLeft> & {
		read inputA: _In_BitwiseShiftLeft,
		read inputB: _In_BitwiseShiftLeft,
		read output: _Out_BitwiseShiftLeft,
	},

	--- Moves Input A's signed 64-bit bit pattern right by Input B places while
	--- preserving its sign. Example: -8 shifted right by 1 outputs -4. Shift
	--- amounts must be from 0 to 63.
	BitwiseShiftRight: ComponentKind<BitwiseShiftRight, _In_BitwiseShiftRight, _Out_BitwiseShiftRight> & {
		read inputA: _In_BitwiseShiftRight,
		read inputB: _In_BitwiseShiftRight,
		read output: _Out_BitwiseShiftRight,
	},

	--- Moves Input A's bit pattern right by Input B places and fills the left with
	--- zeros. Shift amounts must be from 0 to 63.
	BitwiseShiftRightLogical: ComponentKind<BitwiseShiftRightLogical, _In_BitwiseShiftRightLogical, _Out_BitwiseShiftRightLogical> & {
		read inputA: _In_BitwiseShiftRightLogical,
		read inputB: _In_BitwiseShiftRightLogical,
		read output: _Out_BitwiseShiftRightLogical,
	},

	--- Keeps each bit that differs between the inputs. Example: 6 XOR 3 outputs 5.
	BitwiseXOR: ComponentKind<BitwiseXOR, _In_BitwiseXOR, _Out_BitwiseXOR> & {
		read inputA: _In_BitwiseXOR,
		read inputB: _In_BitwiseXOR,
		read output: _Out_BitwiseXOR,
	},

	--- Counts the set bits in a signed 64-bit integer. Example: -1 outputs 64.
	BitwiseBitCount: ComponentKind<BitwiseBitCount, _In_BitwiseBitCount, _Out_BitwiseBitCount> & {
		read input: _In_BitwiseBitCount,
		read output: _Out_BitwiseBitCount,
	},

	--- Flips every bit in a signed 64-bit integer. Example: NOT of 5 outputs -6.
	BitwiseNOT: ComponentKind<BitwiseNOT, _In_BitwiseNOT, _Out_BitwiseNOT> & {
		read input: _In_BitwiseNOT,
		read output: _Out_BitwiseNOT,
	},

	--- Routes an execution pulse through the true or false output based on a
	--- condition.
	Branch: ComponentKind<Branch, _In_Branch, _Out_Branch> & {
		read cond: _In_Branch,
		read exec: _In_Branch,
		read execOutA: _Out_Branch,
		read execOutB: _Out_Branch,
	},

	--- Delays Input by Seconds To Wait before Output; a new value during the wait
	--- replaces the pending one without restarting the delay.
	BufferSeconds: ComponentKind<BufferSeconds, _In_BufferSeconds, _Out_BufferSeconds> & {
		read input: _In_BufferSeconds,
		read output: _Out_BufferSeconds,
		read secondsToWait: _In_BufferSeconds,
		read zeroSecondsToWait: _In_BufferSeconds,
	},

	--- Delays Input by Ticks To Wait before Output; a new value during the wait
	--- replaces the pending one without restarting the delay.
	BufferTicks: ComponentKind<BufferTicks, _In_BufferTicks, _Out_BufferTicks> & {
		read input: _In_BufferTicks,
		read output: _Out_BufferTicks,
		read ticksToWait: _In_BufferTicks,
		read zeroTicksToWait: _In_BufferTicks,
	},

	--- Starts each iteration of the containing For Loop board.
	CallableEntryCountFor: ComponentKind<CallableEntryCountFor, InputPort<CallableEntryCountFor>, _Out_CallableEntryCountFor> & {
		read body: _Out_CallableEntryCountFor,
		read index: _Out_CallableEntryCountFor,
	},

	--- Starts each iteration of the containing For Each Array board with the
	--- element's index and value.
	CallableEntryForEachArray: ComponentKind<CallableEntryForEachArray, InputPort<CallableEntryForEachArray>, _Out_CallableEntryForEachArray> & {
		read body: _Out_CallableEntryForEachArray,
		read index: _Out_CallableEntryForEachArray,
		read value: _Out_CallableEntryForEachArray,
	},

	--- Starts each iteration of the containing For Each Map board with the entry's
	--- key and value.
	CallableEntryForEachMap: ComponentKind<CallableEntryForEachMap, InputPort<CallableEntryForEachMap>, _Out_CallableEntryForEachMap> & {
		read body: _Out_CallableEntryForEachMap,
		read index: _Out_CallableEntryForEachMap,
		read key: _Out_CallableEntryForEachMap,
		read value: _Out_CallableEntryForEachMap,
	},

	--- Starts each run of the containing Function Definition board.
	CallableEntryFunction: ComponentKind<CallableEntryFunction, InputPort<CallableEntryFunction>, _Out_CallableEntryFunction> & {
		read body: _Out_CallableEntryFunction,
	},

	--- Outputs a brief boolean pulse whenever the input value changes.
	ChangeDetector: ComponentKind<ChangeDetector, _In_ChangeDetector, _Out_ChangeDetector> & {
		read input: _In_ChangeDetector,
		read pulseOnChange: _Out_ChangeDetector,
	},

	--- Fires an execution output whenever the input value changes.
	ChangeDetectorExec: ComponentKind<ChangeDetectorExec, _In_ChangeDetectorExec, _Out_ChangeDetectorExec> & {
		read input: _In_ChangeDetectorExec,
		read onChanged: _Out_ChangeDetectorExec,
	},

	--- Emits an execution pulse continuously at a configurable interval.
	Clock: ComponentKind<Clock, _In_Clock, _Out_Clock> & {
		read enabled: _In_Clock,
		read intervalSeconds: _In_Clock,
		read offTimeSeconds: _In_Clock,
		read onTimeSeconds: _In_Clock,
		read pulse: _Out_Clock,
		read pulseOn: _In_Clock,
	},

	--- Blends Color A into Color B in a selected color space.
	ColorBlend: ComponentKind<ColorBlend, _In_ColorBlend, _Out_ColorBlend> & {
		read alpha: _In_ColorBlend,
		read blendSpace: _In_ColorBlend,
		read clampAlpha: _In_ColorBlend,
		read colorA: _In_ColorBlend,
		read colorB: _In_ColorBlend,
		read output: _Out_ColorBlend,
	},

	--- Converts channel values between Linear, sRGB, OkLab, and HSV color spaces.
	ColorConvert: ComponentKind<ColorConvert, _In_ColorConvert, _Out_ColorConvert> & {
		read fromSpace: _In_ColorConvert,
		read input: _In_ColorConvert,
		read output: _Out_ColorConvert,
		read toSpace: _In_ColorConvert,
	},

	--- Formats a linear color as an uppercase sRGB hex code. Adds alpha when
	--- translucent.
	ColorToHex: ComponentKind<ColorToHex, _In_ColorToHex, _Out_ColorToHex> & {
		read hex: _Out_ColorToHex,
		read input: _In_ColorToHex,
	},

	--- Reports whether Input A and Input B are exactly the same. Supports booleans,
	--- numbers, object references, vectors, text, colors, quaternions, and
	--- rotators.
	CompareEqual: ComponentKind<CompareEqual, _In_CompareEqual, _Out_CompareEqual> & {
		read inputA: _In_CompareEqual,
		read inputB: _In_CompareEqual,
		read output: _Out_CompareEqual,
	},

	--- Reports whether Input A is larger than Input B.
	CompareGreater: ComponentKind<CompareGreater, _In_CompareGreater, _Out_CompareGreater> & {
		read inputA: _In_CompareGreater,
		read inputB: _In_CompareGreater,
		read output: _Out_CompareGreater,
	},

	--- Reports whether Input A is larger than or equal to Input B.
	CompareGreaterOrEqual: ComponentKind<CompareGreaterOrEqual, _In_CompareGreaterOrEqual, _Out_CompareGreaterOrEqual> & {
		read inputA: _In_CompareGreaterOrEqual,
		read inputB: _In_CompareGreaterOrEqual,
		read output: _Out_CompareGreaterOrEqual,
	},

	--- Reports whether Input A is smaller than Input B. Accepts integers and
	--- decimals only.
	CompareLess: ComponentKind<CompareLess, _In_CompareLess, _Out_CompareLess> & {
		read inputA: _In_CompareLess,
		read inputB: _In_CompareLess,
		read output: _Out_CompareLess,
	},

	--- Reports whether Input A is smaller than or equal to Input B. Accepts
	--- integers and decimals only.
	CompareLessOrEqual: ComponentKind<CompareLessOrEqual, _In_CompareLessOrEqual, _Out_CompareLessOrEqual> & {
		read inputA: _In_CompareLessOrEqual,
		read inputB: _In_CompareLessOrEqual,
		read output: _Out_CompareLessOrEqual,
	},

	--- Reports whether Input A and Input B are different. Accepts booleans,
	--- numbers, object references, vectors, text, colors, quaternions, and
	--- rotators.
	CompareNotEqual: ComponentKind<CompareNotEqual, _In_CompareNotEqual, _Out_CompareNotEqual> & {
		read inputA: _In_CompareNotEqual,
		read inputB: _In_CompareNotEqual,
		read output: _Out_CompareNotEqual,
	},

	--- Fires On Changed on the update after the connected array or map changes.
	ContainerChangeDetector: ComponentKind<ContainerChangeDetector, _In_ContainerChangeDetector, _Out_ContainerChangeDetector> & {
		read containerRef: _In_ContainerChangeDetector,
		read onChanged: _Out_ContainerChangeDetector,
	},

	--- Changes a value to the output type selected in the gate settings whenever an
	--- automatic conversion is available.
	Convert: ComponentKind<Convert, _In_Convert, _Out_Convert> & {
		read input: _In_Convert,
		read output: _Out_Convert,
		read targetType: _In_Convert,
	},

	--- Increase advances Output through 0..Count-1 and wraps; Decrease moves the
	--- other way. Count 0 counts up indefinitely.
	Cycle: ComponentKind<Cycle, _In_Cycle, _Out_Cycle> & {
		read count: _In_Cycle,
		read exec: _In_Cycle,
		read execDown: _In_Cycle,
		read execOut: _Out_Cycle,
		read execOutDown: _Out_Cycle,
		read output: _Out_Cycle,
		read reset: _In_Cycle,
		read value: _In_Cycle,
	},

	--- Critically-damped follower: drives Value toward Target over SmoothTime.
	Dampen: ComponentKind<Dampen, _In_Dampen, _Out_Dampen> & {
		read smoothTime: _In_Dampen,
		read target: _In_Dampen,
		read value: _Out_Dampen,
	},

	--- Returns the seconds elapsed during the latest world frame.
	DeltaTime: ComponentKind<DeltaTime, InputPort<DeltaTime>, _Out_DeltaTime> & {
		read deltaTime: _Out_DeltaTime,
	},

	--- Creates a quaternion facing along a direction.
	DirectionToRotation: ComponentKind<DirectionToRotation, _In_DirectionToRotation, _Out_DirectionToRotation> & {
		read direction: _In_DirectionToRotation,
		read output: _Out_DirectionToRotation,
	},

	--- Outputs a brief boolean pulse when a number rises or falls.
	EdgeDetector: ComponentKind<EdgeDetector, _In_EdgeDetector, _Out_EdgeDetector> & {
		read input: _In_EdgeDetector,
		read pulseOnFallingEdge: _Out_EdgeDetector,
		read pulseOnRisingEdge: _Out_EdgeDetector,
	},

	--- Fires a rising or falling execution output when a number increases or
	--- decreases.
	EdgeDetectorExec: ComponentKind<EdgeDetectorExec, _In_EdgeDetectorExec, _Out_EdgeDetectorExec> & {
		read input: _In_EdgeDetectorExec,
		read onFallingEdge: _Out_EdgeDetectorExec,
		read onRisingEdge: _Out_EdgeDetectorExec,
	},

	--- Returns the integer for an enum value.
	EnumToInteger: ComponentKind<EnumToInteger, _In_EnumToInteger, _Out_EnumToInteger> & {
		read input: _In_EnumToInteger,
		read output: _Out_EnumToInteger,
	},

	--- Registers a custom slash command. Pulses with the caller and raw arguments
	--- when used.
	EventChatCommand: ComponentKind<EventChatCommand, _In_EventChatCommand, _Out_EventChatCommand> & {
		read arguments: _Out_EventChatCommand,
		read commandName: _In_EventChatCommand,
		read execOut: _Out_EventChatCommand,
		read helpText: _In_EventChatCommand,
		read playerState: _Out_EventChatCommand,
	},

	--- Pulses when a matching Send Personal Custom Event gate owned by the same
	--- player fires.
	EventCustom: ComponentKind<EventCustom, _In_EventCustom, _Out_EventCustom> & {
		read dataOut1: _Out_EventCustom,
		read dataOut2: _Out_EventCustom,
		read dataOut3: _Out_EventCustom,
		read dataOut4: _Out_EventCustom,
		read dataOut5: _Out_EventCustom,
		read dataOut6: _Out_EventCustom,
		read dataOut7: _Out_EventCustom,
		read dataOut8: _Out_EventCustom,
		read eventName: _In_EventCustom,
		read execOut: _Out_EventCustom,
		read isObjectEvent: _In_EventCustom,
	},

	--- Pulses when a matching Send Global Custom Event gate fires regardless of
	--- brick ownership.
	EventCustomGlobal: ComponentKind<EventCustomGlobal, _In_EventCustomGlobal, _Out_EventCustomGlobal> & {
		read dataOut1: _Out_EventCustomGlobal,
		read dataOut2: _Out_EventCustomGlobal,
		read dataOut3: _Out_EventCustomGlobal,
		read dataOut4: _Out_EventCustomGlobal,
		read dataOut5: _Out_EventCustomGlobal,
		read dataOut6: _Out_EventCustomGlobal,
		read dataOut7: _Out_EventCustomGlobal,
		read dataOut8: _Out_EventCustomGlobal,
		read eventName: _In_EventCustomGlobal,
		read execOut: _Out_EventCustomGlobal,
		read isObjectEvent: _In_EventCustomGlobal,
	},

	--- Pulses when a player takes damage and outputs the victim, attacker, weapon,
	--- and damage amount.
	EventGamemodeCharacterDamaged: ComponentKind<EventGamemodeCharacterDamaged, InputPort<EventGamemodeCharacterDamaged>, _Out_EventGamemodeCharacterDamaged> & {
		read attacker: _Out_EventGamemodeCharacterDamaged,
		read attackerWeapon: _Out_EventGamemodeCharacterDamaged,
		read attackerWeaponName: _Out_EventGamemodeCharacterDamaged,
		read character: _Out_EventGamemodeCharacterDamaged,
		read damage: _Out_EventGamemodeCharacterDamaged,
		read execOut: _Out_EventGamemodeCharacterDamaged,
	},

	--- Pulses when a player dies and outputs the victim, killer, and killer's
	--- weapon.
	EventGamemodeCharacterDied: ComponentKind<EventGamemodeCharacterDied, InputPort<EventGamemodeCharacterDied>, _Out_EventGamemodeCharacterDied> & {
		read character: _Out_EventGamemodeCharacterDied,
		read execOut: _Out_EventGamemodeCharacterDied,
		read killer: _Out_EventGamemodeCharacterDied,
		read killerWeapon: _Out_EventGamemodeCharacterDied,
		read killerWeaponName: _Out_EventGamemodeCharacterDied,
	},

	--- Pulses for each trajectory and each melee swing. Outputs the shooter,
	--- weapon, start point, and direction.
	EventGamemodeCharacterFiredWeapon: ComponentKind<EventGamemodeCharacterFiredWeapon, InputPort<EventGamemodeCharacterFiredWeapon>, _Out_EventGamemodeCharacterFiredWeapon> & {
		read character: _Out_EventGamemodeCharacterFiredWeapon,
		read direction: _Out_EventGamemodeCharacterFiredWeapon,
		read execOut: _Out_EventGamemodeCharacterFiredWeapon,
		read start: _Out_EventGamemodeCharacterFiredWeapon,
		read weapon: _Out_EventGamemodeCharacterFiredWeapon,
		read weaponName: _Out_EventGamemodeCharacterFiredWeapon,
	},

	--- Pulses whenever a player's character spawns or respawns and outputs that
	--- character.
	EventGamemodeCharacterSpawned: ComponentKind<EventGamemodeCharacterSpawned, InputPort<EventGamemodeCharacterSpawned>, _Out_EventGamemodeCharacterSpawned> & {
		read character: _Out_EventGamemodeCharacterSpawned,
		read execOut: _Out_EventGamemodeCharacterSpawned,
	},

	--- Pulses when a user joins and outputs their player reference, user ID, and
	--- user name.
	EventGamemodeControllerJoined: ComponentKind<EventGamemodeControllerJoined, InputPort<EventGamemodeControllerJoined>, _Out_EventGamemodeControllerJoined> & {
		read execOut: _Out_EventGamemodeControllerJoined,
		read userId: _Out_EventGamemodeControllerJoined,
		read userName: _Out_EventGamemodeControllerJoined,
	},

	--- Pulses when a user leaves and outputs their user ID and user name.
	EventGamemodeControllerLeft: ComponentKind<EventGamemodeControllerLeft, InputPort<EventGamemodeControllerLeft>, _Out_EventGamemodeControllerLeft> & {
		read execOut: _Out_EventGamemodeControllerLeft,
		read userId: _Out_EventGamemodeControllerLeft,
		read userName: _Out_EventGamemodeControllerLeft,
	},

	--- Pulses when a user joins a team and outputs the team, their persistent
	--- player reference, user ID, and user name.
	EventGamemodeControllerJoinedTeam: ComponentKind<EventGamemodeControllerJoinedTeam, InputPort<EventGamemodeControllerJoinedTeam>, _Out_EventGamemodeControllerJoinedTeam> & {
		read execOut: _Out_EventGamemodeControllerJoinedTeam,
		read playerState: _Out_EventGamemodeControllerJoinedTeam,
		read team: _Out_EventGamemodeControllerJoinedTeam,
		read userId: _Out_EventGamemodeControllerJoinedTeam,
		read userName: _Out_EventGamemodeControllerJoinedTeam,
	},

	--- Pulses when a user leaves a team and outputs the team, their player
	--- reference (empty if they left the server), user ID, and user name.
	EventGamemodeControllerLeftTeam: ComponentKind<EventGamemodeControllerLeftTeam, InputPort<EventGamemodeControllerLeftTeam>, _Out_EventGamemodeControllerLeftTeam> & {
		read execOut: _Out_EventGamemodeControllerLeftTeam,
		read playerState: _Out_EventGamemodeControllerLeftTeam,
		read team: _Out_EventGamemodeControllerLeftTeam,
		read userId: _Out_EventGamemodeControllerLeftTeam,
		read userName: _Out_EventGamemodeControllerLeftTeam,
	},

	--- Pulses when a game mode round ends and outputs its round number.
	EventGamemodeRoundEnd: ComponentKind<EventGamemodeRoundEnd, InputPort<EventGamemodeRoundEnd>, _Out_EventGamemodeRoundEnd> & {
		read execOut: _Out_EventGamemodeRoundEnd,
		read roundNumber: _Out_EventGamemodeRoundEnd,
	},

	--- Pulses when a game mode round begins and outputs its round number.
	EventGamemodeRoundStart: ComponentKind<EventGamemodeRoundStart, InputPort<EventGamemodeRoundStart>, _Out_EventGamemodeRoundStart> & {
		read execOut: _Out_EventGamemodeRoundStart,
		read roundNumber: _Out_EventGamemodeRoundStart,
	},

	--- Pulses once when this gate is placed or loaded with a world or prefab.
	EventLoaded: ComponentKind<EventLoaded, InputPort<EventLoaded>, _Out_EventLoaded> & {
		read execOut: _Out_EventLoaded,
	},

	--- Makes non-interactable bricks on this gate's movable grid clickable and
	--- stays held while a player uses one. Inside a microchip it affects the outer
	--- entity grid; individual brick interactions still override it.
	EventWholeGridInteracted: ComponentKind<EventWholeGridInteracted, _In_EventWholeGridInteracted, _Out_EventWholeGridInteracted> & {
		read allowNearbyInteraction: _In_EventWholeGridInteracted,
		read character: _Out_EventWholeGridInteracted,
		read held: _Out_EventWholeGridInteracted,
		read hiddenInteraction: _In_EventWholeGridInteracted,
		read promptCustomLabel: _In_EventWholeGridInteracted,
	},

	--- Pulses when a brick on this gate's movable grid without its own Target
	--- component is hit. Inside a microchip it affects the outer entity grid, not
	--- the microchip's internal bricks.
	EventWholeGridTargeted: ComponentKind<EventWholeGridTargeted, InputPort<EventWholeGridTargeted>, _Out_EventWholeGridTargeted> & {
		read characterThatJustHit: _Out_EventWholeGridTargeted,
		read damage: _Out_EventWholeGridTargeted,
		read targeted: _Out_EventWholeGridTargeted,
		read weaponNameThatJustHit: _Out_EventWholeGridTargeted,
		read weaponThatJustHit: _Out_EventWholeGridTargeted,
	},

	--- Adds every element from Source to the end of the connected destination
	--- array.
	ArrayVarAppend: ComponentKind<ArrayVarAppend, _In_ArrayVarAppend, _Out_ArrayVarAppend> & {
		read arrayVarRef: _In_ArrayVarAppend,
		read exec: _In_ArrayVarAppend,
		read execOut: _Out_ArrayVarAppend,
		read sourceRef: _In_ArrayVarAppend,
	},

	--- Outputs the average of every value in the connected numeric or vector array.
	--- Is Empty reports when there are no values and Value is its default.
	ArrayVarAverage: ComponentKind<ArrayVarAverage, _In_ArrayVarAverage, _Out_ArrayVarAverage> & {
		read arrayVarRef: _In_ArrayVarAverage,
		read exec: _In_ArrayVarAverage,
		read execOut: _Out_ArrayVarAverage,
		read isEmpty: _Out_ArrayVarAverage,
		read value: _Out_ArrayVarAverage,
	},

	--- Removes every element from the connected array.
	ArrayVarClear: ComponentKind<ArrayVarClear, _In_ArrayVarClear, _Out_ArrayVarClear> & {
		read arrayVarRef: _In_ArrayVarClear,
		read exec: _In_ArrayVarClear,
		read execOut: _Out_ArrayVarClear,
	},

	--- Replaces the destination array with all elements from Source.
	ArrayVarCopyFrom: ComponentKind<ArrayVarCopyFrom, _In_ArrayVarCopyFrom, _Out_ArrayVarCopyFrom> & {
		read arrayVarRef: _In_ArrayVarCopyFrom,
		read exec: _In_ArrayVarCopyFrom,
		read execOut: _Out_ArrayVarCopyFrom,
		read sourceRef: _In_ArrayVarCopyFrom,
	},

	--- Replaces every existing element in the connected array with Value.
	ArrayVarFill: ComponentKind<ArrayVarFill, _In_ArrayVarFill, _Out_ArrayVarFill> & {
		read arrayVarRef: _In_ArrayVarFill,
		read exec: _In_ArrayVarFill,
		read execOut: _Out_ArrayVarFill,
		read value: _In_ArrayVarFill,
	},

	--- Searches the connected array for the first element equal to Value. Found
	--- reports success and Index identifies the matching slot.
	ArrayVarFind: ComponentKind<ArrayVarFind, _In_ArrayVarFind, _Out_ArrayVarFind> & {
		read arrayVarRef: _In_ArrayVarFind,
		read exec: _In_ArrayVarFind,
		read execOut: _Out_ArrayVarFind,
		read found: _Out_ArrayVarFind,
		read index: _Out_ArrayVarFind,
		read value: _In_ArrayVarFind,
	},

	--- Outputs the element at Index. Indices start at 0. Out Of Bounds reports an
	--- invalid index, and Value is its default then.
	ArrayVarGet: ComponentKind<ArrayVarGet, _In_ArrayVarGet, _Out_ArrayVarGet> & {
		read arrayVarRef: _In_ArrayVarGet,
		read exec: _In_ArrayVarGet,
		read execOut: _Out_ArrayVarGet,
		read index: _In_ArrayVarGet,
		read outOfBounds: _Out_ArrayVarGet,
		read value: _Out_ArrayVarGet,
	},

	--- Outputs how many elements are currently stored in the connected array. Valid
	--- indices are 0 to Length minus 1.
	ArrayVarGetLength: ComponentKind<ArrayVarGetLength, _In_ArrayVarGetLength, _Out_ArrayVarGetLength> & {
		read arrayVarRef: _In_ArrayVarGetLength,
		read exec: _In_ArrayVarGetLength,
		read execOut: _Out_ArrayVarGetLength,
		read length: _Out_ArrayVarGetLength,
	},

	--- Inserts Value at Index and shifts later elements up. Using Length appends.
	--- Out Of Bounds reports a failed insert.
	ArrayVarInsert: ComponentKind<ArrayVarInsert, _In_ArrayVarInsert, _Out_ArrayVarInsert> & {
		read arrayVarRef: _In_ArrayVarInsert,
		read exec: _In_ArrayVarInsert,
		read execOut: _Out_ArrayVarInsert,
		read index: _In_ArrayVarInsert,
		read outOfBounds: _Out_ArrayVarInsert,
		read value: _In_ArrayVarInsert,
	},

	--- Joins the connected array into one string using Separator.
	ArrayVarJoin: ComponentKind<ArrayVarJoin, _In_ArrayVarJoin, _Out_ArrayVarJoin> & {
		read arrayVarRef: _In_ArrayVarJoin,
		read exec: _In_ArrayVarJoin,
		read execOut: _Out_ArrayVarJoin,
		read output: _Out_ArrayVarJoin,
		read separator: _In_ArrayVarJoin,
	},

	--- Outputs the highest value in the connected array. Is Empty reports when
	--- there is no result and Value is its default.
	ArrayVarMax: ComponentKind<ArrayVarMax, _In_ArrayVarMax, _Out_ArrayVarMax> & {
		read arrayVarRef: _In_ArrayVarMax,
		read exec: _In_ArrayVarMax,
		read execOut: _Out_ArrayVarMax,
		read isEmpty: _Out_ArrayVarMax,
		read value: _Out_ArrayVarMax,
	},

	--- Outputs the lowest value in the connected array. Is Empty reports when there
	--- is no result and Value is its default.
	ArrayVarMin: ComponentKind<ArrayVarMin, _In_ArrayVarMin, _Out_ArrayVarMin> & {
		read arrayVarRef: _In_ArrayVarMin,
		read exec: _In_ArrayVarMin,
		read execOut: _Out_ArrayVarMin,
		read isEmpty: _Out_ArrayVarMin,
		read value: _Out_ArrayVarMin,
	},

	--- Removes and outputs the last element of the connected array. Is Empty
	--- reports whether the array had no entries to remove; if so, Value is its
	--- default.
	ArrayVarPop: ComponentKind<ArrayVarPop, _In_ArrayVarPop, _Out_ArrayVarPop> & {
		read arrayVarRef: _In_ArrayVarPop,
		read exec: _In_ArrayVarPop,
		read execOut: _Out_ArrayVarPop,
		read isEmpty: _Out_ArrayVarPop,
		read value: _Out_ArrayVarPop,
	},

	--- Adds Value to the end of the connected array.
	ArrayVarPush: ComponentKind<ArrayVarPush, _In_ArrayVarPush, _Out_ArrayVarPush> & {
		read arrayVarRef: _In_ArrayVarPush,
		read exec: _In_ArrayVarPush,
		read execOut: _Out_ArrayVarPush,
		read value: _In_ArrayVarPush,
	},

	--- Removes the element at Index and shifts later elements down. Out Of Bounds
	--- reports an invalid index.
	ArrayVarRemoveAtIndex: ComponentKind<ArrayVarRemoveAtIndex, _In_ArrayVarRemoveAtIndex, _Out_ArrayVarRemoveAtIndex> & {
		read arrayVarRef: _In_ArrayVarRemoveAtIndex,
		read exec: _In_ArrayVarRemoveAtIndex,
		read execOut: _Out_ArrayVarRemoveAtIndex,
		read index: _In_ArrayVarRemoveAtIndex,
		read outOfBounds: _Out_ArrayVarRemoveAtIndex,
	},

	--- Sets the array size. Shrinking removes elements from the end; new elements
	--- start as Value.
	ArrayVarResize: ComponentKind<ArrayVarResize, _In_ArrayVarResize, _Out_ArrayVarResize> & {
		read arrayVarRef: _In_ArrayVarResize,
		read exec: _In_ArrayVarResize,
		read execOut: _Out_ArrayVarResize,
		read size: _In_ArrayVarResize,
		read value: _In_ArrayVarResize,
	},

	--- Reverses the order of the elements in the connected array.
	ArrayVarReverse: ComponentKind<ArrayVarReverse, _In_ArrayVarReverse, _Out_ArrayVarReverse> & {
		read arrayVarRef: _In_ArrayVarReverse,
		read exec: _In_ArrayVarReverse,
		read execOut: _Out_ArrayVarReverse,
	},

	--- Replaces the existing element at Index with Value; an invalid index leaves
	--- the array unchanged.
	ArrayVarSetAtIndex: ComponentKind<ArrayVarSetAtIndex, _In_ArrayVarSetAtIndex, _Out_ArrayVarSetAtIndex> & {
		read arrayVarRef: _In_ArrayVarSetAtIndex,
		read exec: _In_ArrayVarSetAtIndex,
		read execOut: _Out_ArrayVarSetAtIndex,
		read index: _In_ArrayVarSetAtIndex,
		read value: _In_ArrayVarSetAtIndex,
	},

	--- Randomly rearranges all elements in the connected array.
	ArrayVarShuffle: ComponentKind<ArrayVarShuffle, _In_ArrayVarShuffle, _Out_ArrayVarShuffle> & {
		read arrayVarRef: _In_ArrayVarShuffle,
		read exec: _In_ArrayVarShuffle,
		read execOut: _Out_ArrayVarShuffle,
	},

	--- Replaces the destination array with up to Count elements from Source
	--- beginning at Start. Out Of Bounds reports an invalid Start or negative
	--- Count.
	ArrayVarSlice: ComponentKind<ArrayVarSlice, _In_ArrayVarSlice, _Out_ArrayVarSlice> & {
		read arrayVarRef: _In_ArrayVarSlice,
		read count: _In_ArrayVarSlice,
		read exec: _In_ArrayVarSlice,
		read execOut: _Out_ArrayVarSlice,
		read outOfBounds: _Out_ArrayVarSlice,
		read sourceRef: _In_ArrayVarSlice,
		read start: _In_ArrayVarSlice,
	},

	--- Sorts the connected array from lowest to highest, or highest to lowest when
	--- Descending is enabled.
	ArrayVarSort: ComponentKind<ArrayVarSort, _In_ArrayVarSort, _Out_ArrayVarSort> & {
		read arrayVarRef: _In_ArrayVarSort,
		read descending: _In_ArrayVarSort,
		read exec: _In_ArrayVarSort,
		read execOut: _Out_ArrayVarSort,
	},

	--- Adds every value in the connected array and outputs the total.
	ArrayVarSum: ComponentKind<ArrayVarSum, _In_ArrayVarSum, _Out_ArrayVarSum> & {
		read arrayVarRef: _In_ArrayVarSum,
		read exec: _In_ArrayVarSum,
		read execOut: _Out_ArrayVarSum,
		read value: _Out_ArrayVarSum,
	},

	--- Exchanges the elements at Index A and Index B. Out Of Bounds reports an
	--- invalid index.
	ArrayVarSwap: ComponentKind<ArrayVarSwap, _In_ArrayVarSwap, _Out_ArrayVarSwap> & {
		read arrayVarRef: _In_ArrayVarSwap,
		read exec: _In_ArrayVarSwap,
		read execOut: _Out_ArrayVarSwap,
		read indexA: _In_ArrayVarSwap,
		read indexB: _In_ArrayVarSwap,
		read outOfBounds: _Out_ArrayVarSwap,
	},

	--- Replaces a component array's contents with every component on a brick.
	BrickGetComponents: ComponentKind<BrickGetComponents, _In_BrickGetComponents, _Out_BrickGetComponents> & {
		read arrayVarRef: _In_BrickGetComponents,
		read brick: _In_BrickGetComponents,
		read exec: _In_BrickGetComponents,
		read execOut: _Out_BrickGetComponents,
	},

	--- Replaces a brick array's contents with the bricks overlapping a box on a
	--- grid, within the selector's size and count limits. Others' bricks are
	--- included only if the gate's owner may detect others' entities.
	BrickGetInBox: ComponentKind<BrickGetInBox, _In_BrickGetInBox, _Out_BrickGetInBox> & {
		read arrayVarRef: _In_BrickGetInBox,
		read count: _Out_BrickGetInBox,
		read exec: _In_BrickGetInBox,
		read execOut: _Out_BrickGetInBox,
		read failed: _Out_BrickGetInBox,
		read grid: _In_BrickGetInBox,
		read max: _In_BrickGetInBox,
		read min: _In_BrickGetInBox,
		read truncated: _Out_BrickGetInBox,
	},

	--- Replaces an object array variable with a reference to each connected player.
	GamemodeFillArrayFromPlayers: ComponentKind<GamemodeFillArrayFromPlayers, _In_GamemodeFillArrayFromPlayers, _Out_GamemodeFillArrayFromPlayers> & {
		read arrayVarRef: _In_GamemodeFillArrayFromPlayers,
		read exec: _In_GamemodeFillArrayFromPlayers,
		read execOut: _Out_GamemodeFillArrayFromPlayers,
		read includeBuilderMode: _In_GamemodeFillArrayFromPlayers,
	},

	--- Replaces an object array variable with a reference to each player on the
	--- supplied team.
	GamemodeFillArrayFromTeamMembers: ComponentKind<GamemodeFillArrayFromTeamMembers, _In_GamemodeFillArrayFromTeamMembers, _Out_GamemodeFillArrayFromTeamMembers> & {
		read arrayVarRef: _In_GamemodeFillArrayFromTeamMembers,
		read exec: _In_GamemodeFillArrayFromTeamMembers,
		read execOut: _Out_GamemodeFillArrayFromTeamMembers,
		read team: _In_GamemodeFillArrayFromTeamMembers,
	},

	--- Replaces an object-typed array variable's contents with the entities
	--- currently inside the connected zone.
	ZoneGetEntities: ComponentKind<ZoneGetEntities, _In_ZoneGetEntities, _Out_ZoneGetEntities> & {
		read arrayVarRef: _In_ZoneGetEntities,
		read exec: _In_ZoneGetEntities,
		read execOut: _Out_ZoneGetEntities,
		read tagFilter: _In_ZoneGetEntities,
		read zone: _In_ZoneGetEntities,
	},

	--- Replaces an object-typed array variable's contents with the players
	--- currently inside the connected zone.
	ZoneGetPlayers: ComponentKind<ZoneGetPlayers, _In_ZoneGetPlayers, _Out_ZoneGetPlayers> & {
		read arrayVarRef: _In_ZoneGetPlayers,
		read exec: _In_ZoneGetPlayers,
		read execOut: _Out_ZoneGetPlayers,
		read tagFilter: _In_ZoneGetPlayers,
		read zone: _In_ZoneGetPlayers,
	},

	--- Sorts the key array and reorders up to seven companion arrays the same way;
	--- Success requires matching lengths.
	ArrayVarSortMultiple: ComponentKind<ArrayVarSortMultiple, _In_ArrayVarSortMultiple, _Out_ArrayVarSortMultiple> & {
		read arrayVarRef2: _In_ArrayVarSortMultiple,
		read arrayVarRef3: _In_ArrayVarSortMultiple,
		read arrayVarRef4: _In_ArrayVarSortMultiple,
		read arrayVarRef5: _In_ArrayVarSortMultiple,
		read arrayVarRef6: _In_ArrayVarSortMultiple,
		read arrayVarRef7: _In_ArrayVarSortMultiple,
		read arrayVarRef8: _In_ArrayVarSortMultiple,
		read arrayVarRef: _In_ArrayVarSortMultiple,
		read descending: _In_ArrayVarSortMultiple,
		read exec: _In_ArrayVarSortMultiple,
		read execOut: _Out_ArrayVarSortMultiple,
		read success: _Out_ArrayVarSortMultiple,
	},

	--- Deletes a brick after the current update if the gate's owner may build on
	--- it.
	BrickDelete: ComponentKind<BrickDelete, _In_BrickDelete, _Out_BrickDelete> & {
		read brick: _In_BrickDelete,
		read exec: _In_BrickDelete,
		read execOut: _Out_BrickDelete,
		read failed: _Out_BrickDelete,
	},

	--- Moves a brick to a position on its own grid if it fits there and the gate's
	--- owner may build on it.
	BrickSetLocalPosition: ComponentKind<BrickSetLocalPosition, _In_BrickSetLocalPosition, _Out_BrickSetLocalPosition> & {
		read brick: _In_BrickSetLocalPosition,
		read exec: _In_BrickSetLocalPosition,
		read execOut: _Out_BrickSetLocalPosition,
		read failed: _Out_BrickSetLocalPosition,
		read position: _In_BrickSetLocalPosition,
	},

	--- Moves and turns a brick on its own grid in one step if it fits there and the
	--- gate's owner may build on it.
	BrickSetLocalPositionOrientation: ComponentKind<BrickSetLocalPositionOrientation, _In_BrickSetLocalPositionOrientation, _Out_BrickSetLocalPositionOrientation> & {
		read brick: _In_BrickSetLocalPositionOrientation,
		read exec: _In_BrickSetLocalPositionOrientation,
		read execOut: _Out_BrickSetLocalPositionOrientation,
		read failed: _Out_BrickSetLocalPositionOrientation,
		read orientation: _In_BrickSetLocalPositionOrientation,
		read position: _In_BrickSetLocalPositionOrientation,
	},

	--- Turns a brick to an orientation if it fits that way and the gate's owner may
	--- build on it.
	BrickSetOrientation: ComponentKind<BrickSetOrientation, _In_BrickSetOrientation, _Out_BrickSetOrientation> & {
		read brick: _In_BrickSetOrientation,
		read exec: _In_BrickSetOrientation,
		read execOut: _Out_BrickSetOrientation,
		read failed: _Out_BrickSetOrientation,
		read orientation: _In_BrickSetOrientation,
	},

	--- Resizes a procedural brick and places it at a position on its own grid if it
	--- fits and the gate's owner may build on it.
	BrickSetSize: ComponentKind<BrickSetSize, _In_BrickSetSize, _Out_BrickSetSize> & {
		read brick: _In_BrickSetSize,
		read exec: _In_BrickSetSize,
		read execOut: _Out_BrickSetSize,
		read failed: _Out_BrickSetSize,
		read position: _In_BrickSetSize,
		read size: _In_BrickSetSize,
	},

	--- Outputs the brick asset a brick was placed from.
	BrickGetAsset: ComponentKind<BrickGetAsset, _In_BrickGetAsset, _Out_BrickGetAsset> & {
		read brick: _In_BrickGetAsset,
		read brickAsset: _Out_BrickGetAsset,
		read exec: _In_BrickGetAsset,
		read execOut: _Out_BrickGetAsset,
	},

	--- Outputs the grid a brick is on. Inside a microchip, the grid its outermost
	--- microchip brick is on.
	BrickGetGrid: ComponentKind<BrickGetGrid, _In_BrickGetGrid, _Out_BrickGetGrid> & {
		read brick: _In_BrickGetGrid,
		read exec: _In_BrickGetGrid,
		read execOut: _Out_BrickGetGrid,
		read grid: _Out_BrickGetGrid,
		read outerGrid: _Out_BrickGetGrid,
	},

	--- Outputs a brick's position on its own grid.
	BrickGetLocalPosition: ComponentKind<BrickGetLocalPosition, _In_BrickGetLocalPosition, _Out_BrickGetLocalPosition> & {
		read brick: _In_BrickGetLocalPosition,
		read exec: _In_BrickGetLocalPosition,
		read execOut: _Out_BrickGetLocalPosition,
		read position: _Out_BrickGetLocalPosition,
	},

	--- Outputs a brick's world-space location. Inside a microchip, the outermost
	--- microchip brick's.
	BrickGetLocation: ComponentKind<BrickGetLocation, _In_BrickGetLocation, _Out_BrickGetLocation> & {
		read brick: _In_BrickGetLocation,
		read exec: _In_BrickGetLocation,
		read execOut: _Out_BrickGetLocation,
		read location: _Out_BrickGetLocation,
	},

	--- Outputs a brick's world-space location and rotation. Inside a microchip, the
	--- outermost microchip brick's.
	BrickGetLocationRotation: ComponentKind<BrickGetLocationRotation, _In_BrickGetLocationRotation, _Out_BrickGetLocationRotation> & {
		read brick: _In_BrickGetLocationRotation,
		read exec: _In_BrickGetLocationRotation,
		read execOut: _Out_BrickGetLocationRotation,
		read location: _Out_BrickGetLocationRotation,
		read rotation: _Out_BrickGetLocationRotation,
	},

	--- Outputs a brick's orientation on its own grid.
	BrickGetOrientation: ComponentKind<BrickGetOrientation, _In_BrickGetOrientation, _Out_BrickGetOrientation> & {
		read brick: _In_BrickGetOrientation,
		read exec: _In_BrickGetOrientation,
		read execOut: _Out_BrickGetOrientation,
		read orientation: _Out_BrickGetOrientation,
	},

	--- Outputs a brick owner's name. The player itself only while they are online.
	BrickGetOwner: ComponentKind<BrickGetOwner, _In_BrickGetOwner, _Out_BrickGetOwner> & {
		read brick: _In_BrickGetOwner,
		read exec: _In_BrickGetOwner,
		read execOut: _Out_BrickGetOwner,
		read owner: _Out_BrickGetOwner,
		read ownerName: _Out_BrickGetOwner,
	},

	--- Outputs a brick's world-space rotation. Inside a microchip, the outermost
	--- microchip brick's.
	BrickGetRotation: ComponentKind<BrickGetRotation, _In_BrickGetRotation, _Out_BrickGetRotation> & {
		read brick: _In_BrickGetRotation,
		read exec: _In_BrickGetRotation,
		read execOut: _Out_BrickGetRotation,
		read rotation: _Out_BrickGetRotation,
	},

	--- Outputs a brick's size. Extent is the size after its orientation.
	BrickGetSize: ComponentKind<BrickGetSize, _In_BrickGetSize, _Out_BrickGetSize> & {
		read brick: _In_BrickGetSize,
		read exec: _In_BrickGetSize,
		read execOut: _Out_BrickGetSize,
		read extent: _Out_BrickGetSize,
		read size: _Out_BrickGetSize,
	},

	--- Reads the selected setting of the referenced brick when executed.
	GetBrickProperty: ComponentKind<GetBrickProperty, _In_GetBrickProperty, _Out_GetBrickProperty> & {
		read brick: _In_GetBrickProperty,
		read exec: _In_GetBrickProperty,
		read execOut: _Out_GetBrickProperty,
		read property: _In_GetBrickProperty,
		read value: _Out_GetBrickProperty,
	},

	--- Writes Value into the selected setting of the referenced brick when
	--- executed.
	SetBrickProperty: ComponentKind<SetBrickProperty, _In_SetBrickProperty, _Out_SetBrickProperty> & {
		read brick: _In_SetBrickProperty,
		read exec: _In_SetBrickProperty,
		read execOut: _Out_SetBrickProperty,
		read property: _In_SetBrickProperty,
		read value: _In_SetBrickProperty,
	},

	--- Outputs the brick containing a position on a grid; others' bricks only if
	--- the gate's owner may detect others' entities.
	BrickGetAtLocalPosition: ComponentKind<BrickGetAtLocalPosition, _In_BrickGetAtLocalPosition, _Out_BrickGetAtLocalPosition> & {
		read brick: _Out_BrickGetAtLocalPosition,
		read exec: _In_BrickGetAtLocalPosition,
		read execOut: _Out_BrickGetAtLocalPosition,
		read grid: _In_BrickGetAtLocalPosition,
		read position: _In_BrickGetAtLocalPosition,
	},

	--- Places a brick on a grid if it fits and the gate's owner has build
	--- permission there. Cannot place gates or microchips.
	BrickPlace: ComponentKind<BrickPlace, _In_BrickPlace, _Out_BrickPlace> & {
		read brick: _Out_BrickPlace,
		read brickAsset: _In_BrickPlace,
		read color: _In_BrickPlace,
		read exec: _In_BrickPlace,
		read execOut: _Out_BrickPlace,
		read failed: _Out_BrickPlace,
		read grid: _In_BrickPlace,
		read material: _In_BrickPlace,
		read orientation: _In_BrickPlace,
		read position: _In_BrickPlace,
		read size: _In_BrickPlace,
	},

	--- Stops the enclosing loop microchip once the current iteration finishes.
	CallableBreak: ComponentKind<CallableBreak, _In_CallableBreak, _Out_CallableBreak> & {
		read exec: _In_CallableBreak,
		read execOut: _Out_CallableBreak,
	},

	--- Adds the selected brick to the first available slot. Procedural bricks use
	--- the supplied size.
	CharacterAddInventoryBrick: ComponentKind<CharacterAddInventoryBrick, _In_CharacterAddInventoryBrick, _Out_CharacterAddInventoryBrick> & {
		read brickAsset: _In_CharacterAddInventoryBrick,
		read character: _In_CharacterAddInventoryBrick,
		read count: _In_CharacterAddInventoryBrick,
		read exec: _In_CharacterAddInventoryBrick,
		read execOut: _Out_CharacterAddInventoryBrick,
		read proceduralSize: _In_CharacterAddInventoryBrick,
	},

	--- Adds the selected entity type to the first available inventory slot.
	CharacterAddInventoryEntity: ComponentKind<CharacterAddInventoryEntity, _In_CharacterAddInventoryEntity, _Out_CharacterAddInventoryEntity> & {
		read character: _In_CharacterAddInventoryEntity,
		read count: _In_CharacterAddInventoryEntity,
		read entityType: _In_CharacterAddInventoryEntity,
		read exec: _In_CharacterAddInventoryEntity,
		read execOut: _Out_CharacterAddInventoryEntity,
	},

	--- Adds a configured item, brick, or entity entry to the first available
	--- inventory slot.
	CharacterAddInventoryEntry: ComponentKind<CharacterAddInventoryEntry, _In_CharacterAddInventoryEntry, _Out_CharacterAddInventoryEntry> & {
		read character: _In_CharacterAddInventoryEntry,
		read exec: _In_CharacterAddInventoryEntry,
		read execOut: _Out_CharacterAddInventoryEntry,
	},

	--- Adds the selected item type to the first available inventory slot.
	CharacterAddInventoryItem: ComponentKind<CharacterAddInventoryItem, _In_CharacterAddInventoryItem, _Out_CharacterAddInventoryItem> & {
		read character: _In_CharacterAddInventoryItem,
		read exec: _In_CharacterAddInventoryItem,
		read execOut: _Out_CharacterAddInventoryItem,
		read item: _In_CharacterAddInventoryItem,
	},

	--- Adds a customized item to the first available slot.
	CharacterAddInventoryItemAdv: ComponentKind<CharacterAddInventoryItemAdv, _In_CharacterAddInventoryItemAdv, _Out_CharacterAddInventoryItemAdv> & {
		read character: _In_CharacterAddInventoryItemAdv,
		read damageMultiplier: _In_CharacterAddInventoryItemAdv,
		read exec: _In_CharacterAddInventoryItemAdv,
		read execOut: _Out_CharacterAddInventoryItemAdv,
		read itemNameOverride: _In_CharacterAddInventoryItemAdv,
		read itemScale: _In_CharacterAddInventoryItemAdv,
		read itemType: _In_CharacterAddInventoryItemAdv,
		read overrideColors: _In_CharacterAddInventoryItemAdv,
		read projectileOverride: _In_CharacterAddInventoryItemAdv,
		read projectileScaleMultiplier: _In_CharacterAddInventoryItemAdv,
		read weaponSpeedMultiplier: _In_CharacterAddInventoryItemAdv,
	},

	--- Returns a character's aim origin and direction.
	CharacterGetAim: ComponentKind<CharacterGetAim, _In_CharacterGetAim, _Out_CharacterGetAim> & {
		read character: _In_CharacterGetAim,
		read direction: _Out_CharacterGetAim,
		read exec: _In_CharacterGetAim,
		read execOut: _Out_CharacterGetAim,
		read localAim: _In_CharacterGetAim,
		read origin: _Out_CharacterGetAim,
	},

	--- Returns a player's current reserve amount for a weapon resource.
	CharacterGetAmmo: ComponentKind<CharacterGetAmmo, _In_CharacterGetAmmo, _Out_CharacterGetAmmo> & {
		read amount: _Out_CharacterGetAmmo,
		read character: _In_CharacterGetAmmo,
		read exec: _In_CharacterGetAmmo,
		read execOut: _Out_CharacterGetAmmo,
		read resource: _In_CharacterGetAmmo,
	},

	--- Returns the player's current zero-based main inventory slot. -1 when none is
	--- active.
	CharacterGetCurrentInventorySlot: ComponentKind<CharacterGetCurrentInventorySlot, _In_CharacterGetCurrentInventorySlot, _Out_CharacterGetCurrentInventorySlot> & {
		read character: _In_CharacterGetCurrentInventorySlot,
		read exec: _In_CharacterGetCurrentInventorySlot,
		read execOut: _Out_CharacterGetCurrentInventorySlot,
		read slot: _Out_CharacterGetCurrentInventorySlot,
	},

	--- Returns a player's accumulated damage and damage limit.
	CharacterGetDamage: ComponentKind<CharacterGetDamage, _In_CharacterGetDamage, _Out_CharacterGetDamage> & {
		read character: _In_CharacterGetDamage,
		read damage: _Out_CharacterGetDamage,
		read damageLimit: _Out_CharacterGetDamage,
		read exec: _In_CharacterGetDamage,
		read execOut: _Out_CharacterGetDamage,
	},

	--- Reads a specific inventory slot and outputs its item, brick asset or entity
	--- type.
	CharacterGetInventoryEntry: ComponentKind<CharacterGetInventoryEntry, _In_CharacterGetInventoryEntry, _Out_CharacterGetInventoryEntry> & {
		read brickAsset: _Out_CharacterGetInventoryEntry,
		read character: _In_CharacterGetInventoryEntry,
		read entityType: _Out_CharacterGetInventoryEntry,
		read exec: _In_CharacterGetInventoryEntry,
		read execOut: _Out_CharacterGetInventoryEntry,
		read item: _Out_CharacterGetInventoryEntry,
		read slot: _In_CharacterGetInventoryEntry,
	},

	--- Returns a player's scale, where 1 is normal size.
	CharacterGetScale: ComponentKind<CharacterGetScale, _In_CharacterGetScale, _Out_CharacterGetScale> & {
		read character: _In_CharacterGetScale,
		read exec: _In_CharacterGetScale,
		read execOut: _Out_CharacterGetScale,
		read scale: _Out_CharacterGetScale,
	},

	--- Returns the chamber amount for a weapon resource in a specific inventory
	--- slot.
	CharacterGetWeaponChamberAmmo: ComponentKind<CharacterGetWeaponChamberAmmo, _In_CharacterGetWeaponChamberAmmo, _Out_CharacterGetWeaponChamberAmmo> & {
		read amount: _Out_CharacterGetWeaponChamberAmmo,
		read character: _In_CharacterGetWeaponChamberAmmo,
		read exec: _In_CharacterGetWeaponChamberAmmo,
		read execOut: _Out_CharacterGetWeaponChamberAmmo,
		read resource: _In_CharacterGetWeaponChamberAmmo,
		read slot: _In_CharacterGetWeaponChamberAmmo,
	},

	--- Adds to a player's reserve for a weapon resource, clamped to the team's
	--- configured limits.
	CharacterGrantAmmo: ComponentKind<CharacterGrantAmmo, _In_CharacterGrantAmmo, _Out_CharacterGrantAmmo> & {
		read amount: _In_CharacterGrantAmmo,
		read character: _In_CharacterGrantAmmo,
		read exec: _In_CharacterGrantAmmo,
		read execOut: _Out_CharacterGrantAmmo,
		read resource: _In_CharacterGrantAmmo,
	},

	--- Adds to a player's accumulated damage. Negative amounts heal.
	CharacterIncDamage: ComponentKind<CharacterIncDamage, _In_CharacterIncDamage, _Out_CharacterIncDamage> & {
		read amount: _In_CharacterIncDamage,
		read character: _In_CharacterIncDamage,
		read exec: _In_CharacterIncDamage,
		read execOut: _Out_CharacterIncDamage,
	},

	--- Adds chamber ammo to a weapon resource in a specific inventory slot. Stops
	--- at the weapon's limit.
	CharacterIncWeaponChamberAmmo: ComponentKind<CharacterIncWeaponChamberAmmo, _In_CharacterIncWeaponChamberAmmo, _Out_CharacterIncWeaponChamberAmmo> & {
		read amount: _In_CharacterIncWeaponChamberAmmo,
		read character: _In_CharacterIncWeaponChamberAmmo,
		read exec: _In_CharacterIncWeaponChamberAmmo,
		read execOut: _Out_CharacterIncWeaponChamberAmmo,
		read resource: _In_CharacterIncWeaponChamberAmmo,
		read slot: _In_CharacterIncWeaponChamberAmmo,
	},

	--- Sets a player's reserve amount for a weapon resource.
	CharacterSetAmmo: ComponentKind<CharacterSetAmmo, _In_CharacterSetAmmo, _Out_CharacterSetAmmo> & {
		read amount: _In_CharacterSetAmmo,
		read character: _In_CharacterSetAmmo,
		read exec: _In_CharacterSetAmmo,
		read execOut: _Out_CharacterSetAmmo,
		read resource: _In_CharacterSetAmmo,
	},

	--- Changes the active AI behavior on a bot character. Empty clears the bot's
	--- AI.
	CharacterSetBotAI: ComponentKind<CharacterSetBotAI, _In_CharacterSetBotAI, _Out_CharacterSetBotAI> & {
		read botAI: _In_CharacterSetBotAI,
		read character: _In_CharacterSetBotAI,
		read exec: _In_CharacterSetBotAI,
		read execOut: _Out_CharacterSetBotAI,
	},

	--- Sets how much damage the player has taken.
	CharacterSetDamage: ComponentKind<CharacterSetDamage, _In_CharacterSetDamage, _Out_CharacterSetDamage> & {
		read character: _In_CharacterSetDamage,
		read damage: _In_CharacterSetDamage,
		read exec: _In_CharacterSetDamage,
		read execOut: _Out_CharacterSetDamage,
	},

	--- Places the selected brick in a specific inventory slot. Procedural bricks
	--- use the supplied size.
	CharacterSetInventoryBrick: ComponentKind<CharacterSetInventoryBrick, _In_CharacterSetInventoryBrick, _Out_CharacterSetInventoryBrick> & {
		read brickAsset: _In_CharacterSetInventoryBrick,
		read character: _In_CharacterSetInventoryBrick,
		read count: _In_CharacterSetInventoryBrick,
		read exec: _In_CharacterSetInventoryBrick,
		read execOut: _Out_CharacterSetInventoryBrick,
		read proceduralSize: _In_CharacterSetInventoryBrick,
		read slot: _In_CharacterSetInventoryBrick,
	},

	--- Places the selected entity type in a specific inventory slot.
	CharacterSetInventoryEntity: ComponentKind<CharacterSetInventoryEntity, _In_CharacterSetInventoryEntity, _Out_CharacterSetInventoryEntity> & {
		read character: _In_CharacterSetInventoryEntity,
		read count: _In_CharacterSetInventoryEntity,
		read entityType: _In_CharacterSetInventoryEntity,
		read exec: _In_CharacterSetInventoryEntity,
		read execOut: _Out_CharacterSetInventoryEntity,
		read slot: _In_CharacterSetInventoryEntity,
	},

	--- Replaces a specific inventory slot with a configured item, brick, or entity
	--- entry.
	CharacterSetInventoryEntry: ComponentKind<CharacterSetInventoryEntry, _In_CharacterSetInventoryEntry, _Out_CharacterSetInventoryEntry> & {
		read character: _In_CharacterSetInventoryEntry,
		read exec: _In_CharacterSetInventoryEntry,
		read execOut: _Out_CharacterSetInventoryEntry,
		read slot: _In_CharacterSetInventoryEntry,
	},

	--- Places the selected item type in a specific inventory slot.
	CharacterSetInventoryItem: ComponentKind<CharacterSetInventoryItem, _In_CharacterSetInventoryItem, _Out_CharacterSetInventoryItem> & {
		read character: _In_CharacterSetInventoryItem,
		read exec: _In_CharacterSetInventoryItem,
		read execOut: _Out_CharacterSetInventoryItem,
		read item: _In_CharacterSetInventoryItem,
		read slot: _In_CharacterSetInventoryItem,
	},

	--- Replaces a specific slot with a customized item.
	CharacterSetInventoryItemAdv: ComponentKind<CharacterSetInventoryItemAdv, _In_CharacterSetInventoryItemAdv, _Out_CharacterSetInventoryItemAdv> & {
		read character: _In_CharacterSetInventoryItemAdv,
		read damageMultiplier: _In_CharacterSetInventoryItemAdv,
		read exec: _In_CharacterSetInventoryItemAdv,
		read execOut: _Out_CharacterSetInventoryItemAdv,
		read itemNameOverride: _In_CharacterSetInventoryItemAdv,
		read itemScale: _In_CharacterSetInventoryItemAdv,
		read itemType: _In_CharacterSetInventoryItemAdv,
		read overrideColors: _In_CharacterSetInventoryItemAdv,
		read projectileOverride: _In_CharacterSetInventoryItemAdv,
		read projectileScaleMultiplier: _In_CharacterSetInventoryItemAdv,
		read slot: _In_CharacterSetInventoryItemAdv,
		read weaponSpeedMultiplier: _In_CharacterSetInventoryItemAdv,
	},

	--- Scales a player along with their movement, camera, held items and the
	--- projectiles and damage they deal.
	CharacterSetScale: ComponentKind<CharacterSetScale, _In_CharacterSetScale, _Out_CharacterSetScale> & {
		read character: _In_CharacterSetScale,
		read exec: _In_CharacterSetScale,
		read execOut: _Out_CharacterSetScale,
		read scale: _In_CharacterSetScale,
	},

	--- Temporarily allows or denies a gameplay permission for a character.
	--- Overrides their team's setting.
	CharacterSetTempPermission: ComponentKind<CharacterSetTempPermission, _In_CharacterSetTempPermission, _Out_CharacterSetTempPermission> & {
		read character: _In_CharacterSetTempPermission,
		read exec: _In_CharacterSetTempPermission,
		read execOut: _Out_CharacterSetTempPermission,
		read permissionEnable: _In_CharacterSetTempPermission,
		read permissionTagStr: _In_CharacterSetTempPermission,
	},

	--- Sets the chamber amount for a weapon resource in a specific inventory slot,
	--- clamped to the weapon's limits.
	CharacterSetWeaponChamberAmmo: ComponentKind<CharacterSetWeaponChamberAmmo, _In_CharacterSetWeaponChamberAmmo, _Out_CharacterSetWeaponChamberAmmo> & {
		read amount: _In_CharacterSetWeaponChamberAmmo,
		read character: _In_CharacterSetWeaponChamberAmmo,
		read exec: _In_CharacterSetWeaponChamberAmmo,
		read execOut: _Out_CharacterSetWeaponChamberAmmo,
		read resource: _In_CharacterSetWeaponChamberAmmo,
		read slot: _In_CharacterSetWeaponChamberAmmo,
	},

	--- Shows a titled hint on one player's screen.
	CharacterShowHint: ComponentKind<CharacterShowHint, _In_CharacterShowHint, _Out_CharacterShowHint> & {
		read character: _In_CharacterShowHint,
		read exec: _In_CharacterShowHint,
		read execOut: _Out_CharacterShowHint,
		read hintText: _In_CharacterShowHint,
		read hintTitle: _In_CharacterShowHint,
	},

	--- Returns the current character for a persistent player reference.
	CharacterGetFromController: ComponentKind<CharacterGetFromController, _In_CharacterGetFromController, _Out_CharacterGetFromController> & {
		read character: _Out_CharacterGetFromController,
		read exec: _In_CharacterGetFromController,
		read execOut: _Out_CharacterGetFromController,
		read playerState: _In_CharacterGetFromController,
	},

	--- Adds a component of the selected type to the brick when executed and outputs
	--- a reference to it, or to the one already there.
	AddComponent: ComponentKind<AddComponent, _In_AddComponent, _Out_AddComponent> & {
		read brick: _In_AddComponent,
		read component: _Out_AddComponent,
		read componentType: _In_AddComponent,
		read exec: _In_AddComponent,
		read execOut: _Out_AddComponent,
	},

	--- Outputs a reference to the brick's component of the selected type when
	--- executed, or an empty reference when the brick has none.
	GetComponent: ComponentKind<GetComponent, _In_GetComponent, _Out_GetComponent> & {
		read brick: _In_GetComponent,
		read component: _Out_GetComponent,
		read componentType: _In_GetComponent,
		read exec: _In_GetComponent,
		read execOut: _Out_GetComponent,
	},

	--- Removes the brick's component of the selected type after the current update
	--- when executed. Only components that can be added with the applicator are
	--- removed; admin-only and zone components also need the gate owner's
	--- permission to place them.
	RemoveComponent: ComponentKind<RemoveComponent, _In_RemoveComponent, _Out_RemoveComponent> & {
		read brick: _In_RemoveComponent,
		read componentType: _In_RemoveComponent,
		read exec: _In_RemoveComponent,
		read execOut: _Out_RemoveComponent,
	},

	--- Reads the selected property of the referenced component when executed.
	GetComponentProperty: ComponentKind<GetComponentProperty, _In_GetComponentProperty, _Out_GetComponentProperty> & {
		read component: _In_GetComponentProperty,
		read componentType: _In_GetComponentProperty,
		read exec: _In_GetComponentProperty,
		read execOut: _Out_GetComponentProperty,
		read value: _Out_GetComponentProperty,
	},

	--- Writes Value into the selected property of the referenced component when
	--- executed, converting it to the property's type. Wired properties are left
	--- alone.
	SetComponentProperty: ComponentKind<SetComponentProperty, _In_SetComponentProperty, _Out_SetComponentProperty> & {
		read component: _In_SetComponentProperty,
		read componentType: _In_SetComponentProperty,
		read exec: _In_SetComponentProperty,
		read execOut: _Out_SetComponentProperty,
		read value: _In_SetComponentProperty,
	},

	--- Outputs the brick a referenced component is on.
	ComponentGetBrick: ComponentKind<ComponentGetBrick, _In_ComponentGetBrick, _Out_ComponentGetBrick> & {
		read brick: _Out_ComponentGetBrick,
		read component: _In_ComponentGetBrick,
		read exec: _In_ComponentGetBrick,
		read execOut: _Out_ComponentGetBrick,
	},

	--- Moves an entity by a world-space offset and adds rotation to non-player
	--- entities.
	EntityAddLocationRotation: ComponentKind<EntityAddLocationRotation, _In_EntityAddLocationRotation, _Out_EntityAddLocationRotation> & {
		read entity: _In_EntityAddLocationRotation,
		read exec: _In_EntityAddLocationRotation,
		read execOut: _Out_EntityAddLocationRotation,
		read rotation: _In_EntityAddLocationRotation,
		read vector: _In_EntityAddLocationRotation,
	},

	--- Adds linear velocity and, for physics entities, angular velocity.
	EntityAddVelocity: ComponentKind<EntityAddVelocity, _In_EntityAddVelocity, _Out_EntityAddVelocity> & {
		read entity: _In_EntityAddVelocity,
		read exec: _In_EntityAddVelocity,
		read execOut: _Out_EntityAddVelocity,
		read rotation: _In_EntityAddVelocity,
		read vector: _In_EntityAddVelocity,
	},

	--- Replaces an entity's custom properties with a copy of Source's.
	EntityCopyCustomProperties: ComponentKind<EntityCopyCustomProperties, _In_EntityCopyCustomProperties, _Out_EntityCopyCustomProperties> & {
		read entity: _In_EntityCopyCustomProperties,
		read exec: _In_EntityCopyCustomProperties,
		read execOut: _Out_EntityCopyCustomProperties,
		read source: _In_EntityCopyCustomProperties,
	},

	--- Destroys one entity created by a prefab spawner.
	EntityDestroySpawned: ComponentKind<EntityDestroySpawned, _In_EntityDestroySpawned, _Out_EntityDestroySpawned> & {
		read entity: _In_EntityDestroySpawned,
		read exec: _In_EntityDestroySpawned,
		read execOut: _Out_EntityDestroySpawned,
	},

	--- Destroys the entire prefab spawn containing the supplied entity.
	EntityDestroySpawnedPrefab: ComponentKind<EntityDestroySpawnedPrefab, _In_EntityDestroySpawnedPrefab, _Out_EntityDestroySpawnedPrefab> & {
		read entity: _In_EntityDestroySpawnedPrefab,
		read exec: _In_EntityDestroySpawnedPrefab,
		read execOut: _Out_EntityDestroySpawnedPrefab,
	},

	--- Returns the angular velocity of a physics-simulated entity.
	EntityGetAngularVelocity: ComponentKind<EntityGetAngularVelocity, _In_EntityGetAngularVelocity, _Out_EntityGetAngularVelocity> & {
		read angularVelocity: _Out_EntityGetAngularVelocity,
		read entity: _In_EntityGetAngularVelocity,
		read exec: _In_EntityGetAngularVelocity,
		read execOut: _Out_EntityGetAngularVelocity,
	},

	--- Outputs the value stored under Key on an entity, player or dynamic grid.
	--- Found reports whether the key existed.
	EntityGetCustomProperty: ComponentKind<EntityGetCustomProperty, _In_EntityGetCustomProperty, _Out_EntityGetCustomProperty> & {
		read entity: _In_EntityGetCustomProperty,
		read exec: _In_EntityGetCustomProperty,
		read execOut: _Out_EntityGetCustomProperty,
		read found: _Out_EntityGetCustomProperty,
		read key: _In_EntityGetCustomProperty,
		read value: _Out_EntityGetCustomProperty,
	},

	--- Returns what a dropped item holds and who dropped it.
	EntityGetDropContents: ComponentKind<EntityGetDropContents, _In_EntityGetDropContents, _Out_EntityGetDropContents> & {
		read count: _Out_EntityGetDropContents,
		read dropper: _Out_EntityGetDropContents,
		read entity: _In_EntityGetDropContents,
		read exec: _In_EntityGetDropContents,
		read execOut: _Out_EntityGetDropContents,
		read infinite: _Out_EntityGetDropContents,
		read isDrop: _Out_EntityGetDropContents,
		read itemName: _Out_EntityGetDropContents,
		read kind: _Out_EntityGetDropContents,
	},

	--- Returns an entity's world-space movement velocity.
	EntityGetLinearVelocity: ComponentKind<EntityGetLinearVelocity, _In_EntityGetLinearVelocity, _Out_EntityGetLinearVelocity> & {
		read entity: _In_EntityGetLinearVelocity,
		read exec: _In_EntityGetLinearVelocity,
		read execOut: _Out_EntityGetLinearVelocity,
		read linearVelocity: _Out_EntityGetLinearVelocity,
	},

	--- Returns an entity's world-space location.
	EntityGetLocation: ComponentKind<EntityGetLocation, _In_EntityGetLocation, _Out_EntityGetLocation> & {
		read entity: _In_EntityGetLocation,
		read exec: _In_EntityGetLocation,
		read execOut: _Out_EntityGetLocation,
		read vector: _Out_EntityGetLocation,
	},

	--- Returns an entity's world-space location and rotation.
	EntityGetLocationRotation: ComponentKind<EntityGetLocationRotation, _In_EntityGetLocationRotation, _Out_EntityGetLocationRotation> & {
		read entity: _In_EntityGetLocationRotation,
		read exec: _In_EntityGetLocationRotation,
		read execOut: _Out_EntityGetLocationRotation,
		read rotation: _Out_EntityGetLocationRotation,
		read vector: _Out_EntityGetLocationRotation,
	},

	--- Returns an entity's world-space rotation.
	EntityGetRotation: ComponentKind<EntityGetRotation, _In_EntityGetRotation, _Out_EntityGetRotation> & {
		read entity: _In_EntityGetRotation,
		read exec: _In_EntityGetRotation,
		read execOut: _Out_EntityGetRotation,
		read rotation: _Out_EntityGetRotation,
	},

	--- Returns how fast an entity is moving, regardless of direction.
	EntityGetSpeed: ComponentKind<EntityGetSpeed, _In_EntityGetSpeed, _Out_EntityGetSpeed> & {
		read entity: _In_EntityGetSpeed,
		read exec: _In_EntityGetSpeed,
		read execOut: _Out_EntityGetSpeed,
		read speed: _Out_EntityGetSpeed,
	},

	--- Returns an entity's custom tag.
	EntityGetTag: ComponentKind<EntityGetTag, _In_EntityGetTag, _Out_EntityGetTag> & {
		read entity: _In_EntityGetTag,
		read exec: _In_EntityGetTag,
		read execOut: _Out_EntityGetTag,
		read tag: _Out_EntityGetTag,
	},

	--- Returns the game mode team assigned to an entity or dynamic brick grid.
	EntityGetTeam: ComponentKind<EntityGetTeam, _In_EntityGetTeam, _Out_EntityGetTeam> & {
		read entity: _In_EntityGetTeam,
		read exec: _In_EntityGetTeam,
		read execOut: _Out_EntityGetTeam,
		read team: _Out_EntityGetTeam,
	},

	--- Returns an entity's linear and angular velocity.
	EntityGetVelocity: ComponentKind<EntityGetVelocity, _In_EntityGetVelocity, _Out_EntityGetVelocity> & {
		read entity: _In_EntityGetVelocity,
		read exec: _In_EntityGetVelocity,
		read execOut: _Out_EntityGetVelocity,
		read rotation: _Out_EntityGetVelocity,
		read vector: _Out_EntityGetVelocity,
	},

	--- Returns the world-space velocity at a point on a moving or rotating entity.
	EntityGetVelocityAtPoint: ComponentKind<EntityGetVelocityAtPoint, _In_EntityGetVelocityAtPoint, _Out_EntityGetVelocityAtPoint> & {
		read entity: _In_EntityGetVelocityAtPoint,
		read exec: _In_EntityGetVelocityAtPoint,
		read execOut: _Out_EntityGetVelocityAtPoint,
		read linearVelocity: _Out_EntityGetVelocityAtPoint,
		read point: _In_EntityGetVelocityAtPoint,
	},

	--- Returns whether an entity or brick grid is frozen; non-physics and global
	--- grids return true, rigid-jointed children use their outermost welded or
	--- kinematic parent's state.
	EntityIsFrozen: ComponentKind<EntityIsFrozen, _In_EntityIsFrozen, _Out_EntityIsFrozen> & {
		read entity: _In_EntityIsFrozen,
		read exec: _In_EntityIsFrozen,
		read execOut: _Out_EntityIsFrozen,
		read frozen: _Out_EntityIsFrozen,
	},

	--- Plays the selected one-shot sound attached to an entity.
	EntityPlayAudioAt: ComponentKind<EntityPlayAudioAt, _In_EntityPlayAudioAt, _Out_EntityPlayAudioAt> & {
		read audioDescriptor: _In_EntityPlayAudioAt,
		read entity: _In_EntityPlayAudioAt,
		read exec: _In_EntityPlayAudioAt,
		read execOut: _Out_EntityPlayAudioAt,
		read innerRadius: _In_EntityPlayAudioAt,
		read maxDistance: _In_EntityPlayAudioAt,
		read pitchMultiplier: _In_EntityPlayAudioAt,
		read spatialization: _In_EntityPlayAudioAt,
		read volumeMultiplier: _In_EntityPlayAudioAt,
	},

	--- Teleports an entity from one destination frame to another. Keeps its
	--- relative position and rotation.
	EntityRelativeTeleport: ComponentKind<EntityRelativeTeleport, _In_EntityRelativeTeleport, _Out_EntityRelativeTeleport> & {
		read destination: _In_EntityRelativeTeleport,
		read destinationBrick: _In_EntityRelativeTeleport,
		read entity: _In_EntityRelativeTeleport,
		read exec: _In_EntityRelativeTeleport,
		read execOut: _Out_EntityRelativeTeleport,
		read source: _In_EntityRelativeTeleport,
		read sourceBrick: _In_EntityRelativeTeleport,
	},

	--- Removes Key from an entity's custom properties. Found reports whether
	--- anything was removed.
	EntityRemoveCustomProperty: ComponentKind<EntityRemoveCustomProperty, _In_EntityRemoveCustomProperty, _Out_EntityRemoveCustomProperty> & {
		read entity: _In_EntityRemoveCustomProperty,
		read exec: _In_EntityRemoveCustomProperty,
		read execOut: _Out_EntityRemoveCustomProperty,
		read found: _Out_EntityRemoveCustomProperty,
		read key: _In_EntityRemoveCustomProperty,
	},

	--- Sets the angular velocity of a physics-simulated entity.
	EntitySetAngularVelocity: ComponentKind<EntitySetAngularVelocity, _In_EntitySetAngularVelocity, _Out_EntitySetAngularVelocity> & {
		read angularVelocity: _In_EntitySetAngularVelocity,
		read entity: _In_EntitySetAngularVelocity,
		read exec: _In_EntitySetAngularVelocity,
		read execOut: _Out_EntitySetAngularVelocity,
	},

	--- Stores Value under Key on an entity, player or dynamic grid.
	EntitySetCustomProperty: ComponentKind<EntitySetCustomProperty, _In_EntitySetCustomProperty, _Out_EntitySetCustomProperty> & {
		read entity: _In_EntitySetCustomProperty,
		read exec: _In_EntitySetCustomProperty,
		read execOut: _Out_EntitySetCustomProperty,
		read key: _In_EntitySetCustomProperty,
		read value: _In_EntitySetCustomProperty,
	},

	--- Freezes or unfreezes a movable entity.
	EntitySetFrozen: ComponentKind<EntitySetFrozen, _In_EntitySetFrozen, _Out_EntitySetFrozen> & {
		read entity: _In_EntitySetFrozen,
		read exec: _In_EntitySetFrozen,
		read execOut: _Out_EntitySetFrozen,
		read frozen: _In_EntitySetFrozen,
	},

	--- Sets a player's gravity direction from the supplied rotation.
	EntitySetGravityDirection: ComponentKind<EntitySetGravityDirection, _In_EntitySetGravityDirection, _Out_EntitySetGravityDirection> & {
		read entity: _In_EntitySetGravityDirection,
		read exec: _In_EntitySetGravityDirection,
		read execOut: _Out_EntitySetGravityDirection,
		read rotation: _In_EntitySetGravityDirection,
	},

	--- Sets an entity's world-space linear velocity.
	EntitySetLinearVelocity: ComponentKind<EntitySetLinearVelocity, _In_EntitySetLinearVelocity, _Out_EntitySetLinearVelocity> & {
		read entity: _In_EntitySetLinearVelocity,
		read exec: _In_EntitySetLinearVelocity,
		read execOut: _Out_EntitySetLinearVelocity,
		read linearVelocity: _In_EntitySetLinearVelocity,
	},

	--- Teleports an entity to a world-space location without changing its rotation.
	EntitySetLocation: ComponentKind<EntitySetLocation, _In_EntitySetLocation, _Out_EntitySetLocation> & {
		read entity: _In_EntitySetLocation,
		read exec: _In_EntitySetLocation,
		read execOut: _Out_EntitySetLocation,
		read vector: _In_EntitySetLocation,
	},

	--- Teleports an entity to a world-space location and rotation.
	EntitySetLocationRotation: ComponentKind<EntitySetLocationRotation, _In_EntitySetLocationRotation, _Out_EntitySetLocationRotation> & {
		read entity: _In_EntitySetLocationRotation,
		read exec: _In_EntitySetLocationRotation,
		read execOut: _Out_EntitySetLocationRotation,
		read rotation: _In_EntitySetLocationRotation,
		read vector: _In_EntitySetLocationRotation,
	},

	--- Sets an entity's world-space rotation without moving it.
	EntitySetRotation: ComponentKind<EntitySetRotation, _In_EntitySetRotation, _Out_EntitySetRotation> & {
		read entity: _In_EntitySetRotation,
		read exec: _In_EntitySetRotation,
		read execOut: _Out_EntitySetRotation,
		read rotation: _In_EntitySetRotation,
	},

	--- Assigns a custom tag to an entity.
	EntitySetTag: ComponentKind<EntitySetTag, _In_EntitySetTag, _Out_EntitySetTag> & {
		read entity: _In_EntitySetTag,
		read exec: _In_EntitySetTag,
		read execOut: _Out_EntitySetTag,
		read tag: _In_EntitySetTag,
	},

	--- Assigns a game mode team to an entity or dynamic brick grid. An empty team
	--- clears its allegiance.
	EntitySetTeam: ComponentKind<EntitySetTeam, _In_EntitySetTeam, _Out_EntitySetTeam> & {
		read entity: _In_EntitySetTeam,
		read exec: _In_EntitySetTeam,
		read execOut: _Out_EntitySetTeam,
		read team: _In_EntitySetTeam,
	},

	--- Replaces an entity's linear velocity and, for physics entities, angular
	--- velocity.
	EntitySetVelocity: ComponentKind<EntitySetVelocity, _In_EntitySetVelocity, _Out_EntitySetVelocity> & {
		read entity: _In_EntitySetVelocity,
		read exec: _In_EntitySetVelocity,
		read execOut: _Out_EntitySetVelocity,
		read rotation: _In_EntitySetVelocity,
		read vector: _In_EntitySetVelocity,
	},

	--- Shows or hides a physics object or dynamic brick grid; hidden ones render
	--- only for players with a hidden-brick tool.
	EntitySetVisible: ComponentKind<EntitySetVisible, _In_EntitySetVisible, _Out_EntitySetVisible> & {
		read entity: _In_EntitySetVisible,
		read exec: _In_EntitySetVisible,
		read execOut: _Out_EntitySetVisible,
		read visible: _In_EntitySetVisible,
	},

	--- Limits who sees a physics object or dynamic brick grid to one player or
	--- team; independent of Set Entity Visible.
	EntitySetVisibleTo: ComponentKind<EntitySetVisibleTo, _In_EntitySetVisibleTo, _Out_EntitySetVisibleTo> & {
		read entity: _In_EntitySetVisibleTo,
		read exec: _In_EntitySetVisibleTo,
		read execOut: _Out_EntitySetVisibleTo,
		read visibleTo: _In_EntitySetVisibleTo,
	},

	--- Teleports an entity above the connected destination brick and matches its
	--- facing.
	EntityTeleport: ComponentKind<EntityTeleport, _In_EntityTeleport, _Out_EntityTeleport> & {
		read destination: _In_EntityTeleport,
		read entity: _In_EntityTeleport,
		read exec: _In_EntityTeleport,
		read execOut: _Out_EntityTeleport,
		read teleportPoint: _In_EntityTeleport,
	},

	--- Reads the selected environment setting when executed.
	GetEnvironmentProperty: ComponentKind<GetEnvironmentProperty, _In_GetEnvironmentProperty, _Out_GetEnvironmentProperty> & {
		read exec: _In_GetEnvironmentProperty,
		read execOut: _Out_GetEnvironmentProperty,
		read value: _Out_GetEnvironmentProperty,
	},

	--- Writes Value into the selected environment setting, converted and limited as
	--- the environment dialog would. Locked settings are left alone.
	SetEnvironmentProperty: ComponentKind<SetEnvironmentProperty, _In_SetEnvironmentProperty, _Out_SetEnvironmentProperty> & {
		read exec: _In_SetEnvironmentProperty,
		read execOut: _Out_SetEnvironmentProperty,
		read value: _In_SetEnvironmentProperty,
	},

	--- Finds an online player's persistent reference by username, display name, or
	--- user ID.
	FindPlayer: ComponentKind<FindPlayer, _In_FindPlayer, _Out_FindPlayer> & {
		read exec: _In_FindPlayer,
		read execOut: _Out_FindPlayer,
		read player: _Out_FindPlayer,
		read query: _In_FindPlayer,
	},

	--- Sends a chat message to every player.
	GamemodeBroadcastChatMessage: ComponentKind<GamemodeBroadcastChatMessage, _In_GamemodeBroadcastChatMessage, _Out_GamemodeBroadcastChatMessage> & {
		read exec: _In_GamemodeBroadcastChatMessage,
		read execOut: _Out_GamemodeBroadcastChatMessage,
		read message: _In_GamemodeBroadcastChatMessage,
	},

	--- Shows a short status message to every player. Can flash repeated text.
	GamemodeBroadcastStatusMessage: ComponentKind<GamemodeBroadcastStatusMessage, _In_GamemodeBroadcastStatusMessage, _Out_GamemodeBroadcastStatusMessage> & {
		read exec: _In_GamemodeBroadcastStatusMessage,
		read execOut: _Out_GamemodeBroadcastStatusMessage,
		read flashIfUnchanged: _In_GamemodeBroadcastStatusMessage,
		read message: _In_GamemodeBroadcastStatusMessage,
	},

	--- Returns the current game mode round number.
	GamemodeGetCurrentRound: ComponentKind<GamemodeGetCurrentRound, _In_GamemodeGetCurrentRound, _Out_GamemodeGetCurrentRound> & {
		read exec: _In_GamemodeGetCurrentRound,
		read execOut: _Out_GamemodeGetCurrentRound,
		read roundNumber: _Out_GamemodeGetCurrentRound,
	},

	--- Returns one player's integer leaderboard value for a named key.
	GamemodeGetLeaderboardValue: ComponentKind<GamemodeGetLeaderboardValue, _In_GamemodeGetLeaderboardValue, _Out_GamemodeGetLeaderboardValue> & {
		read exec: _In_GamemodeGetLeaderboardValue,
		read execOut: _Out_GamemodeGetLeaderboardValue,
		read key: _In_GamemodeGetLeaderboardValue,
		read playerState: _In_GamemodeGetLeaderboardValue,
		read value: _Out_GamemodeGetLeaderboardValue,
	},

	--- Returns the game mode team assigned to a character.
	GamemodeGetTeam: ComponentKind<GamemodeGetTeam, _In_GamemodeGetTeam, _Out_GamemodeGetTeam> & {
		read character: _In_GamemodeGetTeam,
		read exec: _In_GamemodeGetTeam,
		read execOut: _Out_GamemodeGetTeam,
		read team: _Out_GamemodeGetTeam,
	},

	--- Finds a game mode team by its configured name.
	GamemodeGetTeamByName: ComponentKind<GamemodeGetTeamByName, _In_GamemodeGetTeamByName, _Out_GamemodeGetTeamByName> & {
		read exec: _In_GamemodeGetTeamByName,
		read execOut: _Out_GamemodeGetTeamByName,
		read team: _Out_GamemodeGetTeamByName,
		read teamName: _In_GamemodeGetTeamByName,
	},

	--- Returns a team's integer leaderboard value for a named key.
	GamemodeGetTeamLeaderboardValue: ComponentKind<GamemodeGetTeamLeaderboardValue, _In_GamemodeGetTeamLeaderboardValue, _Out_GamemodeGetTeamLeaderboardValue> & {
		read exec: _In_GamemodeGetTeamLeaderboardValue,
		read execOut: _Out_GamemodeGetTeamLeaderboardValue,
		read key: _In_GamemodeGetTeamLeaderboardValue,
		read team: _In_GamemodeGetTeamLeaderboardValue,
		read value: _Out_GamemodeGetTeamLeaderboardValue,
	},

	--- Returns a team's configured display name.
	GamemodeGetTeamName: ComponentKind<GamemodeGetTeamName, _In_GamemodeGetTeamName, _Out_GamemodeGetTeamName> & {
		read exec: _In_GamemodeGetTeamName,
		read execOut: _Out_GamemodeGetTeamName,
		read team: _In_GamemodeGetTeamName,
		read teamName: _Out_GamemodeGetTeamName,
	},

	--- Adds an amount to one player's integer leaderboard value for a named key.
	GamemodeIncrementLeaderboardValue: ComponentKind<GamemodeIncrementLeaderboardValue, _In_GamemodeIncrementLeaderboardValue, _Out_GamemodeIncrementLeaderboardValue> & {
		read exec: _In_GamemodeIncrementLeaderboardValue,
		read execOut: _Out_GamemodeIncrementLeaderboardValue,
		read key: _In_GamemodeIncrementLeaderboardValue,
		read playerState: _In_GamemodeIncrementLeaderboardValue,
		read value: _In_GamemodeIncrementLeaderboardValue,
	},

	--- Adds an amount to a team's integer leaderboard value for a named key.
	GamemodeIncrementTeamLeaderboardValue: ComponentKind<GamemodeIncrementTeamLeaderboardValue, _In_GamemodeIncrementTeamLeaderboardValue, _Out_GamemodeIncrementTeamLeaderboardValue> & {
		read exec: _In_GamemodeIncrementTeamLeaderboardValue,
		read execOut: _Out_GamemodeIncrementTeamLeaderboardValue,
		read key: _In_GamemodeIncrementTeamLeaderboardValue,
		read team: _In_GamemodeIncrementTeamLeaderboardValue,
		read value: _In_GamemodeIncrementTeamLeaderboardValue,
	},

	--- Ends the round with the supplied player as winner or their team instead. An
	--- empty player is a draw.
	GamemodePlayerWins: ComponentKind<GamemodePlayerWins, _In_GamemodePlayerWins, _Out_GamemodePlayerWins> & {
		read exec: _In_GamemodePlayerWins,
		read execOut: _Out_GamemodePlayerWins,
		read player: _In_GamemodePlayerWins,
		read teamWinsInstead: _In_GamemodePlayerWins,
	},

	--- Sets one player's integer leaderboard value for a named key.
	GamemodeSetLeaderboardValue: ComponentKind<GamemodeSetLeaderboardValue, _In_GamemodeSetLeaderboardValue, _Out_GamemodeSetLeaderboardValue> & {
		read exec: _In_GamemodeSetLeaderboardValue,
		read execOut: _Out_GamemodeSetLeaderboardValue,
		read key: _In_GamemodeSetLeaderboardValue,
		read playerState: _In_GamemodeSetLeaderboardValue,
		read value: _In_GamemodeSetLeaderboardValue,
	},

	--- Moves a player to the supplied team regardless of join restrictions. An
	--- empty team unassigns them.
	GamemodeSetTeam: ComponentKind<GamemodeSetTeam, _In_GamemodeSetTeam, _Out_GamemodeSetTeam> & {
		read exec: _In_GamemodeSetTeam,
		read execOut: _Out_GamemodeSetTeam,
		read pinPlayerToTeam: _In_GamemodeSetTeam,
		read playerState: _In_GamemodeSetTeam,
		read team: _In_GamemodeSetTeam,
	},

	--- Sets a team's integer leaderboard value for a named key.
	GamemodeSetTeamLeaderboardValue: ComponentKind<GamemodeSetTeamLeaderboardValue, _In_GamemodeSetTeamLeaderboardValue, _Out_GamemodeSetTeamLeaderboardValue> & {
		read exec: _In_GamemodeSetTeamLeaderboardValue,
		read execOut: _Out_GamemodeSetTeamLeaderboardValue,
		read key: _In_GamemodeSetTeamLeaderboardValue,
		read team: _In_GamemodeSetTeamLeaderboardValue,
		read value: _In_GamemodeSetTeamLeaderboardValue,
	},

	--- Pins or unpins a player on their current team.
	GamemodeSetTeamPinned: ComponentKind<GamemodeSetTeamPinned, _In_GamemodeSetTeamPinned, _Out_GamemodeSetTeamPinned> & {
		read exec: _In_GamemodeSetTeamPinned,
		read execOut: _Out_GamemodeSetTeamPinned,
		read pinned: _In_GamemodeSetTeamPinned,
		read playerState: _In_GamemodeSetTeamPinned,
	},

	--- Ends the round with the supplied team as winner. An empty team is a draw.
	GamemodeTeamWins: ComponentKind<GamemodeTeamWins, _In_GamemodeTeamWins, _Out_GamemodeTeamWins> & {
		read exec: _In_GamemodeTeamWins,
		read execOut: _Out_GamemodeTeamWins,
		read team: _In_GamemodeTeamWins,
	},

	--- Samples the current vehicle controls of a character or persistent player.
	GetInputs: ComponentKind<GetInputs, _In_GetInputs, _Out_GetInputs> & {
		read exec: _In_GetInputs,
		read execOut: _Out_GetInputs,
		read inputForward: _Out_GetInputs,
		read inputMouseWheel: _Out_GetInputs,
		read inputPitch: _Out_GetInputs,
		read inputRight: _Out_GetInputs,
		read inputRoll: _Out_GetInputs,
		read inputUp: _Out_GetInputs,
		read inputYaw: _Out_GetInputs,
		read player: _In_GetInputs,
		read pressedC: _Out_GetInputs,
		read pressedE: _Out_GetInputs,
		read pressedLeftMouse: _Out_GetInputs,
		read pressedQ: _Out_GetInputs,
		read pressedRightMouse: _Out_GetInputs,
	},

	--- Returns the location and rotation of this gate brick or its outermost
	--- containing microchip.
	GetOwnTransform: ComponentKind<GetOwnTransform, _In_GetOwnTransform, _Out_GetOwnTransform> & {
		read exec: _In_GetOwnTransform,
		read execOut: _Out_GetOwnTransform,
		read location: _Out_GetOwnTransform,
		read rotation: _Out_GetOwnTransform,
	},

	--- Removes every key and value from the connected map.
	MapVarClear: ComponentKind<MapVarClear, _In_MapVarClear, _Out_MapVarClear> & {
		read exec: _In_MapVarClear,
		read execOut: _Out_MapVarClear,
		read mapVarRef: _In_MapVarClear,
	},

	--- Replaces the destination map with every key and value from Source.
	MapVarCopyFrom: ComponentKind<MapVarCopyFrom, _In_MapVarCopyFrom, _Out_MapVarCopyFrom> & {
		read exec: _In_MapVarCopyFrom,
		read execOut: _Out_MapVarCopyFrom,
		read mapVarRef: _In_MapVarCopyFrom,
		read sourceRef: _In_MapVarCopyFrom,
	},

	--- Looks up Key in the connected map and outputs its Value. Found reports
	--- whether the key existed; a missing key outputs the default Value.
	MapVarGet: ComponentKind<MapVarGet, _In_MapVarGet, _Out_MapVarGet> & {
		read exec: _In_MapVarGet,
		read execOut: _Out_MapVarGet,
		read found: _Out_MapVarGet,
		read key: _In_MapVarGet,
		read mapVarRef: _In_MapVarGet,
		read value: _Out_MapVarGet,
	},

	--- Writes every key from the connected map into the connected Array Var.
	MapVarGetKeys: ComponentKind<MapVarGetKeys, _In_MapVarGetKeys, _Out_MapVarGetKeys> & {
		read arrayVarRef: _In_MapVarGetKeys,
		read exec: _In_MapVarGetKeys,
		read execOut: _Out_MapVarGetKeys,
		read includeDead: _In_MapVarGetKeys,
		read mapVarRef: _In_MapVarGetKeys,
	},

	--- Outputs how many key and value pairs are stored in the connected map.
	MapVarGetLength: ComponentKind<MapVarGetLength, _In_MapVarGetLength, _Out_MapVarGetLength> & {
		read exec: _In_MapVarGetLength,
		read execOut: _Out_MapVarGetLength,
		read length: _Out_MapVarGetLength,
		read mapVarRef: _In_MapVarGetLength,
	},

	--- Writes every value from the connected map into the connected Array Var.
	MapVarGetValues: ComponentKind<MapVarGetValues, _In_MapVarGetValues, _Out_MapVarGetValues> & {
		read arrayVarRef: _In_MapVarGetValues,
		read exec: _In_MapVarGetValues,
		read execOut: _Out_MapVarGetValues,
		read mapVarRef: _In_MapVarGetValues,
	},

	--- Checks whether Key exists in the connected map.
	MapVarHas: ComponentKind<MapVarHas, _In_MapVarHas, _Out_MapVarHas> & {
		read exec: _In_MapVarHas,
		read execOut: _Out_MapVarHas,
		read found: _Out_MapVarHas,
		read key: _In_MapVarHas,
		read mapVarRef: _In_MapVarHas,
	},

	--- Removes Key and its value from the connected map. Found reports whether
	--- anything was removed.
	MapVarRemove: ComponentKind<MapVarRemove, _In_MapVarRemove, _Out_MapVarRemove> & {
		read exec: _In_MapVarRemove,
		read execOut: _Out_MapVarRemove,
		read found: _Out_MapVarRemove,
		read key: _In_MapVarRemove,
		read mapVarRef: _In_MapVarRemove,
	},

	--- Stores Value in the connected map under Key.
	MapVarSet: ComponentKind<MapVarSet, _In_MapVarSet, _Out_MapVarSet> & {
		read exec: _In_MapVarSet,
		read execOut: _Out_MapVarSet,
		read key: _In_MapVarSet,
		read mapVarRef: _In_MapVarSet,
		read value: _In_MapVarSet,
	},

	--- Plays a non-spatial sound for one player.
	PlayClientAudio: ComponentKind<PlayClientAudio, _In_PlayClientAudio, _Out_PlayClientAudio> & {
		read audioDescriptor: _In_PlayClientAudio,
		read exec: _In_PlayClientAudio,
		read execOut: _Out_PlayClientAudio,
		read pitchMultiplier: _In_PlayClientAudio,
		read player: _In_PlayClientAudio,
		read volumeMultiplier: _In_PlayClientAudio,
	},

	--- Plays a non-spatial sound for every player.
	PlayGlobalAudio: ComponentKind<PlayGlobalAudio, _In_PlayGlobalAudio, _Out_PlayGlobalAudio> & {
		read audioDescriptor: _In_PlayGlobalAudio,
		read exec: _In_PlayGlobalAudio,
		read execOut: _Out_PlayGlobalAudio,
		read pitchMultiplier: _In_PlayGlobalAudio,
		read volumeMultiplier: _In_PlayGlobalAudio,
	},

	--- Opens a titled dialog for one player. OK Clicked fires when they confirm,
	--- Declined otherwise.
	PlayerStateShowMessageBox: ComponentKind<PlayerStateShowMessageBox, _In_PlayerStateShowMessageBox, _Out_PlayerStateShowMessageBox> & {
		read clickedBy: _Out_PlayerStateShowMessageBox,
		read declined: _Out_PlayerStateShowMessageBox,
		read exec: _In_PlayerStateShowMessageBox,
		read execOut: _Out_PlayerStateShowMessageBox,
		read message: _In_PlayerStateShowMessageBox,
		read okClicked: _Out_PlayerStateShowMessageBox,
		read playerState: _In_PlayerStateShowMessageBox,
		read title: _In_PlayerStateShowMessageBox,
	},

	--- Asks one player to confirm an action. OK Clicked fires on OK, Declined
	--- otherwise.
	PlayerStateShowOkCancelBox: ComponentKind<PlayerStateShowOkCancelBox, _In_PlayerStateShowOkCancelBox, _Out_PlayerStateShowOkCancelBox> & {
		read clickedBy: _Out_PlayerStateShowOkCancelBox,
		read declined: _Out_PlayerStateShowOkCancelBox,
		read exec: _In_PlayerStateShowOkCancelBox,
		read execOut: _Out_PlayerStateShowOkCancelBox,
		read message: _In_PlayerStateShowOkCancelBox,
		read okClicked: _Out_PlayerStateShowOkCancelBox,
		read playerState: _In_PlayerStateShowOkCancelBox,
		read title: _In_PlayerStateShowOkCancelBox,
	},

	--- Asks one player to type a line of text. OK Clicked gives the text, Declined
	--- otherwise.
	PlayerStateShowTextInputBox: ComponentKind<PlayerStateShowTextInputBox, _In_PlayerStateShowTextInputBox, _Out_PlayerStateShowTextInputBox> & {
		read clickedBy: _Out_PlayerStateShowTextInputBox,
		read declined: _Out_PlayerStateShowTextInputBox,
		read exec: _In_PlayerStateShowTextInputBox,
		read execOut: _Out_PlayerStateShowTextInputBox,
		read message: _In_PlayerStateShowTextInputBox,
		read okClicked: _Out_PlayerStateShowTextInputBox,
		read playerState: _In_PlayerStateShowTextInputBox,
		read text: _Out_PlayerStateShowTextInputBox,
		read title: _In_PlayerStateShowTextInputBox,
	},

	--- Asks one player a Yes/No question. Yes Clicked fires on Yes, Declined
	--- otherwise.
	PlayerStateShowYesNoBox: ComponentKind<PlayerStateShowYesNoBox, _In_PlayerStateShowYesNoBox, _Out_PlayerStateShowYesNoBox> & {
		read clickedBy: _Out_PlayerStateShowYesNoBox,
		read declined: _Out_PlayerStateShowYesNoBox,
		read exec: _In_PlayerStateShowYesNoBox,
		read execOut: _Out_PlayerStateShowYesNoBox,
		read message: _In_PlayerStateShowYesNoBox,
		read playerState: _In_PlayerStateShowYesNoBox,
		read title: _In_PlayerStateShowYesNoBox,
		read yesClicked: _Out_PlayerStateShowYesNoBox,
	},

	--- Removes the player's current character and respawns them.
	PlayerStateForceRespawn: ComponentKind<PlayerStateForceRespawn, _In_PlayerStateForceRespawn, _Out_PlayerStateForceRespawn> & {
		read exec: _In_PlayerStateForceRespawn,
		read execOut: _Out_PlayerStateForceRespawn,
		read playerState: _In_PlayerStateForceRespawn,
	},

	--- Returns the name currently shown for a player or bot.
	PlayerStateGetDisplayName: ComponentKind<PlayerStateGetDisplayName, _In_PlayerStateGetDisplayName, _Out_PlayerStateGetDisplayName> & {
		read displayName: _Out_PlayerStateGetDisplayName,
		read exec: _In_PlayerStateGetDisplayName,
		read execOut: _Out_PlayerStateGetDisplayName,
		read playerState: _In_PlayerStateGetDisplayName,
	},

	--- Returns a player's persistent account ID as text.
	PlayerStateGetUserId: ComponentKind<PlayerStateGetUserId, _In_PlayerStateGetUserId, _Out_PlayerStateGetUserId> & {
		read exec: _In_PlayerStateGetUserId,
		read execOut: _Out_PlayerStateGetUserId,
		read playerState: _In_PlayerStateGetUserId,
		read userId: _Out_PlayerStateGetUserId,
	},

	--- Returns a player's account user name.
	PlayerStateGetUserName: ComponentKind<PlayerStateGetUserName, _In_PlayerStateGetUserName, _Out_PlayerStateGetUserName> & {
		read exec: _In_PlayerStateGetUserName,
		read execOut: _Out_PlayerStateGetUserName,
		read playerState: _In_PlayerStateGetUserName,
		read userName: _Out_PlayerStateGetUserName,
	},

	--- Checks whether a player has a named gameplay permission.
	PlayerStateHasPermission: ComponentKind<PlayerStateHasPermission, _In_PlayerStateHasPermission, _Out_PlayerStateHasPermission> & {
		read exec: _In_PlayerStateHasPermission,
		read execOut: _Out_PlayerStateHasPermission,
		read hasPermission: _Out_PlayerStateHasPermission,
		read permissionName: _In_PlayerStateHasPermission,
		read playerState: _In_PlayerStateHasPermission,
	},

	--- Checks whether a player belongs to a named permissions role.
	PlayerStateHasRole: ComponentKind<PlayerStateHasRole, _In_PlayerStateHasRole, _Out_PlayerStateHasRole> & {
		read exec: _In_PlayerStateHasRole,
		read execOut: _Out_PlayerStateHasRole,
		read hasRole: _Out_PlayerStateHasRole,
		read playerState: _In_PlayerStateHasRole,
		read roleName: _In_PlayerStateHasRole,
	},

	--- Checks whether a player is trusted by the owner of this gate's brick.
	PlayerStateIsTrustedByBrickOwner: ComponentKind<PlayerStateIsTrustedByBrickOwner, _In_PlayerStateIsTrustedByBrickOwner, _Out_PlayerStateIsTrustedByBrickOwner> & {
		read brickHandle: _In_PlayerStateIsTrustedByBrickOwner,
		read exec: _In_PlayerStateIsTrustedByBrickOwner,
		read execOut: _Out_PlayerStateIsTrustedByBrickOwner,
		read isTrusted: _Out_PlayerStateIsTrustedByBrickOwner,
		read playerState: _In_PlayerStateIsTrustedByBrickOwner,
	},

	--- Allows or prevents a player from respawning.
	PlayerStateSetCanRespawn: ComponentKind<PlayerStateSetCanRespawn, _In_PlayerStateSetCanRespawn, _Out_PlayerStateSetCanRespawn> & {
		read canRespawn: _In_PlayerStateSetCanRespawn,
		read exec: _In_PlayerStateSetCanRespawn,
		read execOut: _Out_PlayerStateSetCanRespawn,
		read playerState: _In_PlayerStateSetCanRespawn,
	},

	--- Sends a chat message only one player can see.
	PlayerStateShowChatMessage: ComponentKind<PlayerStateShowChatMessage, _In_PlayerStateShowChatMessage, _Out_PlayerStateShowChatMessage> & {
		read exec: _In_PlayerStateShowChatMessage,
		read execOut: _Out_PlayerStateShowChatMessage,
		read message: _In_PlayerStateShowChatMessage,
		read playerState: _In_PlayerStateShowChatMessage,
	},

	--- Shows a short status message on one player's screen.
	PlayerStateShowStatusMessage: ComponentKind<PlayerStateShowStatusMessage, _In_PlayerStateShowStatusMessage, _Out_PlayerStateShowStatusMessage> & {
		read exec: _In_PlayerStateShowStatusMessage,
		read execOut: _Out_PlayerStateShowStatusMessage,
		read message: _In_PlayerStateShowStatusMessage,
		read playerState: _In_PlayerStateShowStatusMessage,
	},

	--- Creates or updates styled HUD text for one player.
	PlayerStateDisplayText: ComponentKind<PlayerStateDisplayText, _In_PlayerStateDisplayText, _Out_PlayerStateDisplayText> & {
		read angle: _In_PlayerStateDisplayText,
		read background: _In_PlayerStateDisplayText,
		read backgroundColor: _In_PlayerStateDisplayText,
		read backgroundCornerRadius: _In_PlayerStateDisplayText,
		read easing: _In_PlayerStateDisplayText,
		read exec: _In_PlayerStateDisplayText,
		read execOut: _Out_PlayerStateDisplayText,
		read font: _In_PlayerStateDisplayText,
		read fontColor: _In_PlayerStateDisplayText,
		read fontSize: _In_PlayerStateDisplayText,
		read justification: _In_PlayerStateDisplayText,
		read letterSpacing: _In_PlayerStateDisplayText,
		read lifetime: _In_PlayerStateDisplayText,
		read lineHeight: _In_PlayerStateDisplayText,
		read miteredOutline: _In_PlayerStateDisplayText,
		read outlineColor: _In_PlayerStateDisplayText,
		read outlineSize: _In_PlayerStateDisplayText,
		read playerState: _In_PlayerStateDisplayText,
		read shadowColor: _In_PlayerStateDisplayText,
		read skew: _In_PlayerStateDisplayText,
		read text: _In_PlayerStateDisplayText,
		read textId: _In_PlayerStateDisplayText,
		read textIdOut: _Out_PlayerStateDisplayText,
		read transition: _In_PlayerStateDisplayText,
		read typeface: _In_PlayerStateDisplayText,
		read wrapWidth: _In_PlayerStateDisplayText,
		read zOrder: _In_PlayerStateDisplayText,
	},

	--- Returns the persistent player reference for a character or player entity.
	PlayerStateGetFromEntity: ComponentKind<PlayerStateGetFromEntity, _In_PlayerStateGetFromEntity, _Out_PlayerStateGetFromEntity> & {
		read entity: _In_PlayerStateGetFromEntity,
		read exec: _In_PlayerStateGetFromEntity,
		read execOut: _Out_PlayerStateGetFromEntity,
		read playerState: _Out_PlayerStateGetFromEntity,
	},

	--- Spawns a prefab relative to this gate.
	PrefabSpawner: ComponentKind<PrefabSpawner, _In_PrefabSpawner, _Out_PrefabSpawner> & {
		read destroyAll: _In_PrefabSpawner,
		read entity: _Out_PrefabSpawner,
		read exec: _In_PrefabSpawner,
		read execOut: _Out_PrefabSpawner,
		read lifetime: _In_PrefabSpawner,
		read limit: _In_PrefabSpawner,
		read spawnOffset: _In_PrefabSpawner,
		read spawnOffsetRotation: _In_PrefabSpawner,
		read spawnVelocity: _In_PrefabSpawner,
	},

	--- Writes text to the server log with a Wire Graph prefix.
	PrintToConsole: ComponentKind<PrintToConsole, _In_PrintToConsole, _Out_PrintToConsole> & {
		read exec: _In_PrintToConsole,
		read execOut: _Out_PrintToConsole,
		read text: _In_PrintToConsole,
	},

	--- Gives a player their own copy of the rule they are under.
	AddPlayerRule: ComponentKind<AddPlayerRule, _In_AddPlayerRule, _Out_AddPlayerRule> & {
		read character: _In_AddPlayerRule,
		read exec: _In_AddPlayerRule,
		read execOut: _Out_AddPlayerRule,
	},

	--- Reads a setting of the rule a player is under, or the rule's default when
	--- none applies.
	GetPlayerRuleProperty: ComponentKind<GetPlayerRuleProperty, _In_GetPlayerRuleProperty, _Out_GetPlayerRuleProperty> & {
		read character: _In_GetPlayerRuleProperty,
		read exec: _In_GetPlayerRuleProperty,
		read execOut: _Out_GetPlayerRuleProperty,
		read value: _Out_GetPlayerRuleProperty,
	},

	--- Returns whether a rule applies to a player, from their own copy, their team
	--- or the gamemode.
	HasPlayerRule: ComponentKind<HasPlayerRule, _In_HasPlayerRule, _Out_HasPlayerRule> & {
		read character: _In_HasPlayerRule,
		read exec: _In_HasPlayerRule,
		read execOut: _Out_HasPlayerRule,
		read hasRule: _Out_HasPlayerRule,
	},

	--- Removes a player's own copy of a rule.
	RemovePlayerRule: ComponentKind<RemovePlayerRule, _In_RemovePlayerRule, _Out_RemovePlayerRule> & {
		read character: _In_RemovePlayerRule,
		read exec: _In_RemovePlayerRule,
		read execOut: _Out_RemovePlayerRule,
	},

	--- Writes a setting of a player's own copy of a rule. Validation matches the
	--- gamemode dialog.
	SetPlayerRuleProperty: ComponentKind<SetPlayerRuleProperty, _In_SetPlayerRuleProperty, _Out_SetPlayerRuleProperty> & {
		read character: _In_SetPlayerRuleProperty,
		read exec: _In_SetPlayerRuleProperty,
		read execOut: _Out_SetPlayerRuleProperty,
		read value: _In_SetPlayerRuleProperty,
	},

	--- Gives a team a temporary copy of the rule it is under.
	AddTeamRule: ComponentKind<AddTeamRule, _In_AddTeamRule, _Out_AddTeamRule> & {
		read exec: _In_AddTeamRule,
		read execOut: _Out_AddTeamRule,
		read team: _In_AddTeamRule,
	},

	--- Reads a setting of the rule a team is under, or the rule's default when none
	--- applies.
	GetTeamRuleProperty: ComponentKind<GetTeamRuleProperty, _In_GetTeamRuleProperty, _Out_GetTeamRuleProperty> & {
		read exec: _In_GetTeamRuleProperty,
		read execOut: _Out_GetTeamRuleProperty,
		read team: _In_GetTeamRuleProperty,
		read value: _Out_GetTeamRuleProperty,
	},

	--- Returns whether a rule applies to a team, from its temporary copy, its
	--- configuration or the gamemode.
	HasTeamRule: ComponentKind<HasTeamRule, _In_HasTeamRule, _Out_HasTeamRule> & {
		read exec: _In_HasTeamRule,
		read execOut: _Out_HasTeamRule,
		read hasRule: _Out_HasTeamRule,
		read team: _In_HasTeamRule,
	},

	--- Removes a team's temporary copy of a rule.
	RemoveTeamRule: ComponentKind<RemoveTeamRule, _In_RemoveTeamRule, _Out_RemoveTeamRule> & {
		read exec: _In_RemoveTeamRule,
		read execOut: _Out_RemoveTeamRule,
		read team: _In_RemoveTeamRule,
	},

	--- Writes a setting of a team's temporary copy of a rule. Validation matches
	--- the gamemode dialog.
	SetTeamRuleProperty: ComponentKind<SetTeamRuleProperty, _In_SetTeamRuleProperty, _Out_SetTeamRuleProperty> & {
		read exec: _In_SetTeamRuleProperty,
		read execOut: _Out_SetTeamRuleProperty,
		read team: _In_SetTeamRuleProperty,
		read value: _In_SetTeamRuleProperty,
	},

	--- Spawns the selected projectile type's normal impact explosion at this gate.
	SpawnExplosion: ComponentKind<SpawnExplosion, _In_SpawnExplosion, _Out_SpawnExplosion> & {
		read damageMultiplier: _In_SpawnExplosion,
		read exec: _In_SpawnExplosion,
		read execOut: _Out_SpawnExplosion,
		read instigator: _In_SpawnExplosion,
		read projectileType: _In_SpawnExplosion,
		read scaleMultiplier: _In_SpawnExplosion,
		read spawnOffset: _In_SpawnExplosion,
	},

	--- Spawns the projectile type's normal impact explosion at a world position.
	SpawnExplosionAt: ComponentKind<SpawnExplosionAt, _In_SpawnExplosionAt, _Out_SpawnExplosionAt> & {
		read damageMultiplier: _In_SpawnExplosionAt,
		read exec: _In_SpawnExplosionAt,
		read execOut: _Out_SpawnExplosionAt,
		read instigator: _In_SpawnExplosionAt,
		read projectileType: _In_SpawnExplosionAt,
		read scaleMultiplier: _In_SpawnExplosionAt,
		read worldPosition: _In_SpawnExplosionAt,
	},

	--- Traces a ray or sphere from a configurable world or local origin.
	Sweep: ComponentKind<Sweep, _In_Sweep, _Out_Sweep> & {
		read additionalIgnoredEntities: _In_Sweep,
		read collisionChannel: _In_Sweep,
		read detectBricks: _In_Sweep,
		read detectDrops: _In_Sweep,
		read detectMap: _In_Sweep,
		read detectPhysics: _In_Sweep,
		read detectPlayers1: _In_Sweep,
		read detectPlayers2: _In_Sweep,
		read detectPlayers3: _In_Sweep,
		read detectPlayers4: _In_Sweep,
		read direction: _In_Sweep,
		read distance: _In_Sweep,
		read exec: _In_Sweep,
		read execOut: _Out_Sweep,
		read hit: _Out_Sweep,
		read hitBrick: _Out_Sweep,
		read hitColor: _Out_Sweep,
		read hitDistance: _Out_Sweep,
		read hitEntity: _Out_Sweep,
		read hitLocation: _Out_Sweep,
		read hitNormal: _Out_Sweep,
		read ignoreEntity: _In_Sweep,
		read ignoreOwningGrid: _In_Sweep,
		read miss: _Out_Sweep,
		read origin: _In_Sweep,
		read radius: _In_Sweep,
		read relative: _In_Sweep,
	},

	--- Traces a ray or sphere outward from this brick in a chosen local direction.
	SweepSimple: ComponentKind<SweepSimple, _In_SweepSimple, _Out_SweepSimple> & {
		read collisionChannel: _In_SweepSimple,
		read detectBricks: _In_SweepSimple,
		read detectDrops: _In_SweepSimple,
		read detectMap: _In_SweepSimple,
		read detectPhysics: _In_SweepSimple,
		read detectPlayers1: _In_SweepSimple,
		read detectPlayers2: _In_SweepSimple,
		read detectPlayers3: _In_SweepSimple,
		read detectPlayers4: _In_SweepSimple,
		read direction: _In_SweepSimple,
		read distance: _In_SweepSimple,
		read exec: _In_SweepSimple,
		read execOut: _Out_SweepSimple,
		read hit: _Out_SweepSimple,
		read hitBrick: _Out_SweepSimple,
		read hitColor: _Out_SweepSimple,
		read hitDistance: _Out_SweepSimple,
		read hitEntity: _Out_SweepSimple,
		read hitLocation: _Out_SweepSimple,
		read hitNormal: _Out_SweepSimple,
		read miss: _Out_SweepSimple,
		read radius: _In_SweepSimple,
		read spreadBiasedTowardsCenter: _In_SweepSimple,
		read spreadConeAngle: _In_SweepSimple,
	},

	--- Reads the value stored in the connected Var.
	VarGet: ComponentKind<VarGet, _In_VarGet, _Out_VarGet> & {
		read exec: _In_VarGet,
		read execOut: _Out_VarGet,
		read value: _In_VarGet,
		read varRef: _In_VarGet,
	},

	--- Adds Value to the connected numeric or vector Var.
	VarIncrement: ComponentKind<VarIncrement, _In_VarIncrement, _Out_VarIncrement> & {
		read exec: _In_VarIncrement,
		read execOut: _Out_VarIncrement,
		read value: _In_VarIncrement,
		read varRef: _In_VarIncrement,
	},

	--- Replaces the value stored in the connected Var.
	VarSet: ComponentKind<VarSet, _In_VarSet, _Out_VarSet> & {
		read changeType: _In_VarSet,
		read exec: _In_VarSet,
		read execOut: _Out_VarSet,
		read value: _In_VarSet,
		read varRef: _In_VarSet,
	},

	--- Rounds a decimal up to the nearest whole value. Example: -2.8 outputs -2.
	Ceil: ComponentKind<Ceil, _In_Ceil, _Out_Ceil> & {
		read input: _In_Ceil,
		read output: _Out_Ceil,
	},

	--- Rounds a decimal down to the nearest whole value. Example: -2.2 outputs -3.
	Floor: ComponentKind<Floor, _In_Floor, _Out_Floor> & {
		read input: _In_Floor,
		read output: _Out_Floor,
	},

	--- Returns the angle in radians whose cosine is Input. Example: 0 outputs pi /
	--- 2.
	MathAcos: ComponentKind<MathAcos, _In_MathAcos, _Out_MathAcos> & {
		read input: _In_MathAcos,
		read output: _Out_MathAcos,
	},

	--- Returns the inverse hyperbolic cosine of Input. Example: 1 outputs 0.
	MathAcosh: ComponentKind<MathAcosh, _In_MathAcosh, _Out_MathAcosh> & {
		read input: _In_MathAcosh,
		read output: _Out_MathAcosh,
	},

	--- Returns the angle in radians whose sine is Input. Example: 1 outputs pi / 2.
	MathAsin: ComponentKind<MathAsin, _In_MathAsin, _Out_MathAsin> & {
		read input: _In_MathAsin,
		read output: _Out_MathAsin,
	},

	--- Returns the inverse hyperbolic sine of Input.
	MathAsinh: ComponentKind<MathAsinh, _In_MathAsinh, _Out_MathAsinh> & {
		read input: _In_MathAsinh,
		read output: _Out_MathAsinh,
	},

	--- Returns the angle in radians whose tangent is Input, between -pi / 2 and pi
	--- / 2. Example: 1 outputs pi / 4.
	MathAtan: ComponentKind<MathAtan, _In_MathAtan, _Out_MathAtan> & {
		read input: _In_MathAtan,
		read output: _Out_MathAtan,
	},

	--- Returns the inverse hyperbolic tangent of Input. Input must be between -1
	--- and 1.
	MathAtanh: ComponentKind<MathAtanh, _In_MathAtanh, _Out_MathAtanh> & {
		read input: _In_MathAtanh,
		read output: _Out_MathAtanh,
	},

	--- Returns the cosine of Input in radians.
	MathCos: ComponentKind<MathCos, _In_MathCos, _Out_MathCos> & {
		read input: _In_MathCos,
		read output: _Out_MathCos,
	},

	--- Returns the hyperbolic cosine of Input.
	MathCosh: ComponentKind<MathCosh, _In_MathCosh, _Out_MathCosh> & {
		read input: _In_MathCosh,
		read output: _Out_MathCosh,
	},

	--- Converts an angle from degrees to radians. Example: 180 degrees outputs pi
	--- radians.
	MathDegreesToRadians: ComponentKind<MathDegreesToRadians, _In_MathDegreesToRadians, _Out_MathDegreesToRadians> & {
		read input: _In_MathDegreesToRadians,
		read output: _Out_MathDegreesToRadians,
	},

	--- Raises Euler's number e to the power of Input. Example: Input 1 outputs
	--- about 2.718.
	MathExp: ComponentKind<MathExp, _In_MathExp, _Out_MathExp> & {
		read input: _In_MathExp,
		read output: _Out_MathExp,
	},

	--- Returns the natural logarithm of Input. Input must be positive. Example: e
	--- outputs 1.
	MathLn: ComponentKind<MathLn, _In_MathLn, _Out_MathLn> & {
		read input: _In_MathLn,
		read output: _Out_MathLn,
	},

	--- Converts an angle from radians to degrees. Example: pi radians outputs 180
	--- degrees.
	MathRadiansToDegrees: ComponentKind<MathRadiansToDegrees, _In_MathRadiansToDegrees, _Out_MathRadiansToDegrees> & {
		read input: _In_MathRadiansToDegrees,
		read output: _Out_MathRadiansToDegrees,
	},

	--- Returns the sine of Input in radians.
	MathSin: ComponentKind<MathSin, _In_MathSin, _Out_MathSin> & {
		read input: _In_MathSin,
		read output: _Out_MathSin,
	},

	--- Returns the hyperbolic sine of Input.
	MathSinh: ComponentKind<MathSinh, _In_MathSinh, _Out_MathSinh> & {
		read input: _In_MathSinh,
		read output: _Out_MathSinh,
	},

	--- Returns the non-negative square root of decimal Input. Example: 9 outputs 3.
	--- Negative inputs output NaN.
	MathSqrt: ComponentKind<MathSqrt, _In_MathSqrt, _Out_MathSqrt> & {
		read input: _In_MathSqrt,
		read output: _Out_MathSqrt,
	},

	--- Returns the tangent of Input measured in radians.
	MathTan: ComponentKind<MathTan, _In_MathTan, _Out_MathTan> & {
		read input: _In_MathTan,
		read output: _Out_MathTan,
	},

	--- Returns the hyperbolic tangent of Input.
	MathTanh: ComponentKind<MathTanh, _In_MathTanh, _Out_MathTanh> & {
		read input: _In_MathTanh,
		read output: _Out_MathTanh,
	},

	--- Rounds a decimal to the nearest whole value. Halves round up.
	Round: ComponentKind<Round, _In_Round, _Out_Round> & {
		read input: _In_Round,
		read output: _Out_Round,
	},

	--- Formats a Unix timestamp with date placeholders in UTC or server local time.
	FormatDate: ComponentKind<FormatDate, _In_FormatDate, _Out_FormatDate> & {
		read format: _In_FormatDate,
		read output: _Out_FormatDate,
		read success: _Out_FormatDate,
		read unixEpoch: _In_FormatDate,
		read useUTC: _In_FormatDate,
	},

	--- Synchronously executes the bound Function Definition.
	FunctionCall: ComponentKind<FunctionCall, _In_FunctionCall, _Out_FunctionCall> & {
		read abortReason: _In_FunctionCall,
		read aborted: _Out_FunctionCall,
		read completed: _Out_FunctionCall,
		read definition: _In_FunctionCall,
		read exec: _In_FunctionCall,
		read input0: _In_FunctionCall,
		read input1: _In_FunctionCall,
		read input2: _In_FunctionCall,
		read input3: _In_FunctionCall,
		read input4: _In_FunctionCall,
		read input5: _In_FunctionCall,
		read input6: _In_FunctionCall,
		read input7: _In_FunctionCall,
		read iterationsExecuted: _Out_FunctionCall,
		read output0: _Out_FunctionCall,
		read output1: _Out_FunctionCall,
		read output2: _Out_FunctionCall,
		read output3: _Out_FunctionCall,
		read output4: _Out_FunctionCall,
		read output5: _Out_FunctionCall,
		read output6: _Out_FunctionCall,
		read output7: _Out_FunctionCall,
	},

	--- Defines a named input to the containing Function Definition.
	FunctionInput: ComponentKind<FunctionInput, _In_FunctionInput, _Out_FunctionInput> & {
		read defaultValue: _In_FunctionInput,
		read portLabel: _In_FunctionInput,
		read portOrder: _In_FunctionInput,
		read value: _Out_FunctionInput,
	},

	--- Defines a named output of the containing Function Definition.
	FunctionOutput: ComponentKind<FunctionOutput, _In_FunctionOutput, OutputPort<FunctionOutput>> & {
		read defaultValue: _In_FunctionOutput,
		read portLabel: _In_FunctionOutput,
		read portOrder: _In_FunctionOutput,
	},

	--- Returns whether the supplied team is the special builder team.
	GamemodeIsBuilderTeam: ComponentKind<GamemodeIsBuilderTeam, _In_GamemodeIsBuilderTeam, _Out_GamemodeIsBuilderTeam> & {
		read result: _Out_GamemodeIsBuilderTeam,
		read team: _In_GamemodeIsBuilderTeam,
	},

	--- Returns whether the supplied team is the special unaffiliated team.
	GamemodeIsUnaffiliatedTeam: ComponentKind<GamemodeIsUnaffiliatedTeam, _In_GamemodeIsUnaffiliatedTeam, _Out_GamemodeIsUnaffiliatedTeam> & {
		read result: _Out_GamemodeIsUnaffiliatedTeam,
		read team: _In_GamemodeIsUnaffiliatedTeam,
	},

	--- Returns the current UTC Unix timestamp in whole seconds.
	GetUnixEpoch: ComponentKind<GetUnixEpoch, InputPort<GetUnixEpoch>, _Out_GetUnixEpoch> & {
		read unixEpoch: _Out_GetUnixEpoch,
	},

	--- Outputs which type of value is on the wire.
	GetValueType: ComponentKind<GetValueType, _In_GetValueType, _Out_GetValueType> & {
		read input: _In_GetValueType,
		read type: _Out_GetValueType,
	},

	--- Chooses a value in the selected enum from an integer. Numbers outside the
	--- range clamp or wrap.
	IntegerToEnum: ComponentKind<IntegerToEnum, _In_IntegerToEnum, _Out_IntegerToEnum> & {
		read input: _In_IntegerToEnum,
		read output: _Out_IntegerToEnum,
		read wrap: _In_IntegerToEnum,
	},

	--- Returns the opposite rotation.
	InvertRotation: ComponentKind<InvertRotation, _In_InvertRotation, _Out_InvertRotation> & {
		read input: _In_InvertRotation,
		read output: _Out_InvertRotation,
	},

	--- Returns the pickup asset that grants the supplied item asset.
	ItemToPickup: ComponentKind<ItemToPickup, _In_ItemToPickup, _Out_ItemToPickup> & {
		read input: _In_ItemToPickup,
		read output: _Out_ItemToPickup,
	},

	--- Outputs true only when both inputs are true.
	LogicalAND: ComponentKind<LogicalAND, _In_LogicalAND, _Out_LogicalAND> & {
		read inputA: _In_LogicalAND,
		read inputB: _In_LogicalAND,
		read output: _Out_LogicalAND,
	},

	--- Outputs false only when both inputs are true.
	LogicalNAND: ComponentKind<LogicalNAND, _In_LogicalNAND, _Out_LogicalNAND> & {
		read inputA: _In_LogicalNAND,
		read inputB: _In_LogicalNAND,
		read output: _Out_LogicalNAND,
	},

	--- Outputs true only when both inputs are false.
	LogicalNOR: ComponentKind<LogicalNOR, _In_LogicalNOR, _Out_LogicalNOR> & {
		read inputA: _In_LogicalNOR,
		read inputB: _In_LogicalNOR,
		read output: _Out_LogicalNOR,
	},

	--- Outputs true when either input is true.
	LogicalOR: ComponentKind<LogicalOR, _In_LogicalOR, _Out_LogicalOR> & {
		read inputA: _In_LogicalOR,
		read inputB: _In_LogicalOR,
		read output: _Out_LogicalOR,
	},

	--- Outputs true when exactly one input is true.
	LogicalXOR: ComponentKind<LogicalXOR, _In_LogicalXOR, _Out_LogicalXOR> & {
		read inputA: _In_LogicalXOR,
		read inputB: _In_LogicalXOR,
		read output: _Out_LogicalXOR,
	},

	--- Outputs the opposite of the input.
	LogicalNOT: ComponentKind<LogicalNOT, _In_LogicalNOT, _Out_LogicalNOT> & {
		read input: _In_LogicalNOT,
		read output: _Out_LogicalNOT,
	},

	--- Combines linear red, green, blue, and alpha channel values into a color.
	MakeColor: ComponentKind<MakeColor, _In_MakeColor, _Out_MakeColor> & {
		read a: _In_MakeColor,
		read b: _In_MakeColor,
		read g: _In_MakeColor,
		read output: _Out_MakeColor,
		read r: _In_MakeColor,
	},

	--- Parses an sRGB hex color into a linear color. Invalid text outputs black.
	MakeColorHex: ComponentKind<MakeColorHex, _In_MakeColorHex, _Out_MakeColorHex> & {
		read hex: _In_MakeColorHex,
		read output: _Out_MakeColorHex,
	},

	--- Builds a linear color from 0-255 sRGB channel values.
	MakeColorSRGB: ComponentKind<MakeColorSRGB, _In_MakeColorSRGB, _Out_MakeColorSRGB> & {
		read a: _In_MakeColorSRGB,
		read b: _In_MakeColorSRGB,
		read g: _In_MakeColorSRGB,
		read output: _Out_MakeColorSRGB,
		read r: _In_MakeColorSRGB,
	},

	--- Combines raw X, Y, Z, and W components into a quaternion without
	--- normalizing.
	MakeQuaternion: ComponentKind<MakeQuaternion, _In_MakeQuaternion, _Out_MakeQuaternion> & {
		read output: _Out_MakeQuaternion,
		read w: _In_MakeQuaternion,
		read x: _In_MakeQuaternion,
		read y: _In_MakeQuaternion,
		read z: _In_MakeQuaternion,
	},

	--- Combines Pitch, Yaw, and Roll degrees into one rotation.
	MakeRotation: ComponentKind<MakeRotation, _In_MakeRotation, _Out_MakeRotation> & {
		read output: _Out_MakeRotation,
		read pitch: _In_MakeRotation,
		read roll: _In_MakeRotation,
		read yaw: _In_MakeRotation,
	},

	--- Combines separate X, Y, and Z numbers into one vector.
	MakeVector: ComponentKind<MakeVector, _In_MakeVector, _Out_MakeVector> & {
		read output: _Out_MakeVector,
		read x: _In_MakeVector,
		read y: _In_MakeVector,
		read z: _In_MakeVector,
	},

	--- Stores values under unique keys and provides a Map Var Ref for map gates.
	MapVar: ComponentKind<MapVar, InputPort<MapVar>, _Out_MapVar> & {
		read mapVarRef: _Out_MapVar,
	},

	--- Returns the angle in radians from the positive X axis to the point (X, Y).
	--- Example: Y 1 and X 0 outputs pi / 2.
	MathAtan2: ComponentKind<MathAtan2, _In_MathAtan2, _Out_MathAtan2> & {
		read output: _Out_MathAtan2,
		read x: _In_MathAtan2,
		read y: _In_MathAtan2,
	},

	--- Returns the logarithm of Input in the chosen Base. Input and Base must be
	--- positive. Example: Input 100 with Base 10 outputs 2.
	MathLogBase: ComponentKind<MathLogBase, _In_MathLogBase, _Out_MathLogBase> & {
		read base: _In_MathLogBase,
		read input: _In_MathLogBase,
		read output: _Out_MathLogBase,
	},

	--- Raises the decimal Input to the decimal Exponent. Example: Input 3 with
	--- Exponent 2 outputs 9. A negative input with a fractional exponent outputs
	--- NaN.
	MathPow: ComponentKind<MathPow, _In_MathPow, _Out_MathPow> & {
		read exponent: _In_MathPow,
		read input: _In_MathPow,
		read output: _Out_MathPow,
	},

	--- A microchip brick that holds a separate internal wire board brick grid.
	Microchip: ComponentKind<Microchip, InputPort<Microchip>, OutputPort<Microchip>>,

	--- Runs the contained board synchronously Count times and then emits Completed.
	MicrochipCountFor: ComponentKind<MicrochipCountFor, _In_MicrochipCountFor, _Out_MicrochipCountFor> & {
		read abortReason: _In_MicrochipCountFor,
		read aborted: _Out_MicrochipCountFor,
		read callableOutputChain: _Out_MicrochipCountFor,
		read completed: _Out_MicrochipCountFor,
		read count: _In_MicrochipCountFor,
		read exec: _In_MicrochipCountFor,
		read firstIndex: _In_MicrochipCountFor,
		read iterationsExecuted: _Out_MicrochipCountFor,
		read runAcrossTicks: _In_MicrochipCountFor,
		read running: _Out_MicrochipCountFor,
		read step: _In_MicrochipCountFor,
	},

	--- Runs the contained board synchronously for each element in an array
	--- variable.
	MicrochipForEachArray: ComponentKind<MicrochipForEachArray, _In_MicrochipForEachArray, _Out_MicrochipForEachArray> & {
		read abortReason: _In_MicrochipForEachArray,
		read aborted: _Out_MicrochipForEachArray,
		read arrayVarRef: _In_MicrochipForEachArray,
		read callableOutputChain: _Out_MicrochipForEachArray,
		read completed: _Out_MicrochipForEachArray,
		read exec: _In_MicrochipForEachArray,
		read iterationsExecuted: _Out_MicrochipForEachArray,
		read runAcrossTicks: _In_MicrochipForEachArray,
		read running: _Out_MicrochipForEachArray,
	},

	--- Runs the contained board synchronously for each entry in a map variable.
	MicrochipForEachMap: ComponentKind<MicrochipForEachMap, _In_MicrochipForEachMap, _Out_MicrochipForEachMap> & {
		read abortReason: _In_MicrochipForEachMap,
		read aborted: _Out_MicrochipForEachMap,
		read callableOutputChain: _Out_MicrochipForEachMap,
		read completed: _Out_MicrochipForEachMap,
		read exec: _In_MicrochipForEachMap,
		read iterationsExecuted: _Out_MicrochipForEachMap,
		read mapVarRef: _In_MicrochipForEachMap,
		read runAcrossTicks: _In_MicrochipForEachMap,
		read running: _Out_MicrochipForEachMap,
	},

	--- A microchip whose inner board runs start to finish each time a Function Call
	--- gate bound to it fires.
	MicrochipFunctionDefinition: ComponentKind<MicrochipFunctionDefinition, InputPort<MicrochipFunctionDefinition>, _Out_MicrochipFunctionDefinition> & {
		read definition: _Out_MicrochipFunctionDefinition,
	},

	--- Placed inside a microchip grid. Acts as a rerouter that appears as an input
	--- port on the parent microchip brick. Wires from outside the microchip connect
	--- to the port; wires inside connect from this brick.
	MicrochipInput: ComponentKind<MicrochipInput, _In_MicrochipInput, _Out_MicrochipInput> & {
		read callableChainOut: _Out_MicrochipInput,
		read callableDefault: _In_MicrochipInput,
		read callableMirror: _Out_MicrochipInput,
		read input: _In_MicrochipInput,
		read output: _Out_MicrochipInput,
		read portLabel: _In_MicrochipInput,
		read portOrder: _In_MicrochipInput,
	},

	--- Placed inside a microchip grid. Acts as a rerouter that appears as an output
	--- port on the parent microchip brick. Wires inside the microchip connect to
	--- this brick; wires outside connect from the port.
	MicrochipOutput: ComponentKind<MicrochipOutput, _In_MicrochipOutput, _Out_MicrochipOutput> & {
		read callableDefault: _In_MicrochipOutput,
		read callableResult: _Out_MicrochipOutput,
		read input: _In_MicrochipOutput,
		read output: _Out_MicrochipOutput,
		read portLabel: _In_MicrochipOutput,
		read portOrder: _In_MicrochipOutput,
	},

	--- Reports whether A and B differ by no more than Tolerance. Supports numbers,
	--- vectors, rotators, quaternions, and colors; a negative tolerance is treated
	--- as 0.
	NearlyEqual: ComponentKind<NearlyEqual, _In_NearlyEqual, _Out_NearlyEqual> & {
		read inputA: _In_NearlyEqual,
		read inputB: _In_NearlyEqual,
		read output: _Out_NearlyEqual,
		read tolerance: _In_NearlyEqual,
	},

	--- Returns the smallest angle in degrees between two orientations.
	QuatAngleBetween: ComponentKind<QuatAngleBetween, _In_QuatAngleBetween, _Out_QuatAngleBetween> & {
		read inputA: _In_QuatAngleBetween,
		read inputB: _In_QuatAngleBetween,
		read output: _Out_QuatAngleBetween,
	},

	--- Finds the shortest rotation that turns the From direction into To.
	QuatBetween: ComponentKind<QuatBetween, _In_QuatBetween, _Out_QuatBetween> & {
		read from: _In_QuatBetween,
		read output: _Out_QuatBetween,
		read to: _In_QuatBetween,
	},

	--- Returns the raw four-component dot product of two quaternions.
	QuatDotProduct: ComponentKind<QuatDotProduct, _In_QuatDotProduct, _Out_QuatDotProduct> & {
		read inputA: _In_QuatDotProduct,
		read inputB: _In_QuatDotProduct,
		read output: _Out_QuatDotProduct,
	},

	--- Creates a quaternion that rotates by an angle in degrees around an axis.
	QuatFromAxisAngle: ComponentKind<QuatFromAxisAngle, _In_QuatFromAxisAngle, _Out_QuatFromAxisAngle> & {
		read angle: _In_QuatFromAxisAngle,
		read axis: _In_QuatFromAxisAngle,
		read output: _Out_QuatFromAxisAngle,
	},

	--- Blends between two orientations by Alpha.
	QuatSlerp: ComponentKind<QuatSlerp, _In_QuatSlerp, _Out_QuatSlerp> & {
		read alpha: _In_QuatSlerp,
		read clampAlpha: _In_QuatSlerp,
		read inputA: _In_QuatSlerp,
		read inputB: _In_QuatSlerp,
		read output: _Out_QuatSlerp,
		read shortestPath: _In_QuatSlerp,
	},

	--- Breaks a quaternion into its rotation axis and angle in degrees.
	QuatToAxisAngle: ComponentKind<QuatToAxisAngle, _In_QuatToAxisAngle, _Out_QuatToAxisAngle> & {
		read angle: _Out_QuatToAxisAngle,
		read axis: _Out_QuatToAxisAngle,
		read input: _In_QuatToAxisAngle,
	},

	--- Replays each Exec In pulse and its data inputs in arrival order after
	--- Seconds To Wait.
	QueueSeconds: ComponentKind<QueueSeconds, _In_QueueSeconds, _Out_QueueSeconds> & {
		read dataIn1: _In_QueueSeconds,
		read dataIn2: _In_QueueSeconds,
		read dataIn3: _In_QueueSeconds,
		read dataIn4: _In_QueueSeconds,
		read dataIn5: _In_QueueSeconds,
		read dataIn6: _In_QueueSeconds,
		read dataIn7: _In_QueueSeconds,
		read dataIn8: _In_QueueSeconds,
		read dataOut1: _Out_QueueSeconds,
		read dataOut2: _Out_QueueSeconds,
		read dataOut3: _Out_QueueSeconds,
		read dataOut4: _Out_QueueSeconds,
		read dataOut5: _Out_QueueSeconds,
		read dataOut6: _Out_QueueSeconds,
		read dataOut7: _Out_QueueSeconds,
		read dataOut8: _Out_QueueSeconds,
		read execIn: _In_QueueSeconds,
		read execOut: _Out_QueueSeconds,
		read secondsToWait: _In_QueueSeconds,
	},

	--- Replays each Exec In pulse and its data inputs in arrival order after Ticks
	--- To Wait.
	QueueTicks: ComponentKind<QueueTicks, _In_QueueTicks, _Out_QueueTicks> & {
		read dataIn1: _In_QueueTicks,
		read dataIn2: _In_QueueTicks,
		read dataIn3: _In_QueueTicks,
		read dataIn4: _In_QueueTicks,
		read dataIn5: _In_QueueTicks,
		read dataIn6: _In_QueueTicks,
		read dataIn7: _In_QueueTicks,
		read dataIn8: _In_QueueTicks,
		read dataOut1: _Out_QueueTicks,
		read dataOut2: _Out_QueueTicks,
		read dataOut3: _Out_QueueTicks,
		read dataOut4: _Out_QueueTicks,
		read dataOut5: _Out_QueueTicks,
		read dataOut6: _Out_QueueTicks,
		read dataOut7: _Out_QueueTicks,
		read dataOut8: _Out_QueueTicks,
		read execIn: _In_QueueTicks,
		read execOut: _Out_QueueTicks,
		read ticksToWait: _In_QueueTicks,
	},

	--- Generates a random value between Min and Max on each execution pulse.
	Random: ComponentKind<Random, _In_Random, _Out_Random> & {
		read exec: _In_Random,
		read execOut: _Out_Random,
		read max: _In_Random,
		read min: _In_Random,
		read output: _Out_Random,
	},

	--- Outputs the brick grid this brick is on.
	ReadBrickGrid: ComponentKind<ReadBrickGrid, InputPort<ReadBrickGrid>, _Out_ReadBrickGrid> & {
		read brickGrid: _Out_ReadBrickGrid,
	},

	--- Maps a number from the input range to the output range with an easing curve.
	--- Values outside the input range are not clamped.
	Remap: ComponentKind<Remap, _In_Remap, _Out_Remap> & {
		read direction: _In_Remap,
		read easing: _In_Remap,
		read inputMax: _In_Remap,
		read inputMin: _In_Remap,
		read output: _Out_Remap,
		read outputMax: _In_Remap,
		read outputMin: _In_Remap,
		read value: _In_Remap,
	},

	--- Applies a quaternion rotation to a vector.
	RotateVector: ComponentKind<RotateVector, _In_RotateVector, _Out_RotateVector> & {
		read output: _Out_RotateVector,
		read rotation: _In_RotateVector,
		read vector: _In_RotateVector,
	},

	--- Returns the forward direction of a quaternion.
	RotationToDirection: ComponentKind<RotationToDirection, _In_RotationToDirection, _Out_RotationToDirection> & {
		read output: _Out_RotationToDirection,
		read rotation: _In_RotationToDirection,
	},

	--- Triggers matching Personal Custom Event gates owned by the same player, or
	--- matching object events on the Target brick grid.
	SendCustomEvent: ComponentKind<SendCustomEvent, _In_SendCustomEvent, _Out_SendCustomEvent> & {
		read dataIn1: _In_SendCustomEvent,
		read dataIn2: _In_SendCustomEvent,
		read dataIn3: _In_SendCustomEvent,
		read dataIn4: _In_SendCustomEvent,
		read dataIn5: _In_SendCustomEvent,
		read dataIn6: _In_SendCustomEvent,
		read dataIn7: _In_SendCustomEvent,
		read dataIn8: _In_SendCustomEvent,
		read eventName: _In_SendCustomEvent,
		read execIn: _In_SendCustomEvent,
		read execOut: _Out_SendCustomEvent,
		read target: _In_SendCustomEvent,
	},

	--- Triggers matching Global Custom Event gates regardless of brick ownership,
	--- or matching object events on the Target brick grid.
	SendCustomEventGlobal: ComponentKind<SendCustomEventGlobal, _In_SendCustomEventGlobal, _Out_SendCustomEventGlobal> & {
		read dataIn1: _In_SendCustomEventGlobal,
		read dataIn2: _In_SendCustomEventGlobal,
		read dataIn3: _In_SendCustomEventGlobal,
		read dataIn4: _In_SendCustomEventGlobal,
		read dataIn5: _In_SendCustomEventGlobal,
		read dataIn6: _In_SendCustomEventGlobal,
		read dataIn7: _In_SendCustomEventGlobal,
		read dataIn8: _In_SendCustomEventGlobal,
		read eventName: _In_SendCustomEventGlobal,
		read execIn: _In_SendCustomEventGlobal,
		read execOut: _Out_SendCustomEventGlobal,
		read target: _In_SendCustomEventGlobal,
	},

	--- Returns the seconds since the current server world started.
	ServerUptime: ComponentKind<ServerUptime, InputPort<ServerUptime>, _Out_ServerUptime> & {
		read uptime: _Out_ServerUptime,
	},

	--- Separates a linear color into red, green, blue, and alpha values.
	SplitColor: ComponentKind<SplitColor, _In_SplitColor, _Out_SplitColor> & {
		read a: _Out_SplitColor,
		read b: _Out_SplitColor,
		read g: _Out_SplitColor,
		read input: _In_SplitColor,
		read r: _Out_SplitColor,
	},

	--- Converts a linear color into 0-255 sRGB channel values.
	SplitColorSRGB: ComponentKind<SplitColorSRGB, _In_SplitColorSRGB, _Out_SplitColorSRGB> & {
		read a: _Out_SplitColorSRGB,
		read b: _Out_SplitColorSRGB,
		read g: _Out_SplitColorSRGB,
		read input: _In_SplitColorSRGB,
		read r: _Out_SplitColorSRGB,
	},

	--- Separates a quaternion into its raw X, Y, Z, and W components.
	SplitQuaternion: ComponentKind<SplitQuaternion, _In_SplitQuaternion, _Out_SplitQuaternion> & {
		read input: _In_SplitQuaternion,
		read w: _Out_SplitQuaternion,
		read x: _Out_SplitQuaternion,
		read y: _Out_SplitQuaternion,
		read z: _Out_SplitQuaternion,
	},

	--- Separates a rotation into Pitch, Yaw, and Roll degrees.
	SplitRotation: ComponentKind<SplitRotation, _In_SplitRotation, _Out_SplitRotation> & {
		read input: _In_SplitRotation,
		read pitch: _Out_SplitRotation,
		read roll: _Out_SplitRotation,
		read yaw: _Out_SplitRotation,
	},

	--- Separates a vector into its X, Y, and Z numbers.
	SplitVector: ComponentKind<SplitVector, _In_SplitVector, _Out_SplitVector> & {
		read input: _In_SplitVector,
		read x: _Out_SplitVector,
		read y: _Out_SplitVector,
		read z: _Out_SplitVector,
	},

	--- Counts Time up in seconds while running.
	Stopwatch: ComponentKind<Stopwatch, _In_Stopwatch, _Out_Stopwatch> & {
		read expired: _Out_Stopwatch,
		read limit: _In_Stopwatch,
		read pause: _In_Stopwatch,
		read restart: _In_Stopwatch,
		read resume: _In_Stopwatch,
		read time: _Out_Stopwatch,
	},

	--- Returns the Unicode number for the first character and whether conversion
	--- succeeded.
	StringCharacterToCodepoint: ComponentKind<StringCharacterToCodepoint, _In_StringCharacterToCodepoint, _Out_StringCharacterToCodepoint> & {
		read character: _In_StringCharacterToCodepoint,
		read codepoint: _Out_StringCharacterToCodepoint,
		read success: _Out_StringCharacterToCodepoint,
	},

	--- Creates a character from a valid Unicode number and reports success.
	StringCodepointToCharacter: ComponentKind<StringCodepointToCharacter, _In_StringCodepointToCharacter, _Out_StringCodepointToCharacter> & {
		read character: _Out_StringCodepointToCharacter,
		read codepoint: _In_StringCodepointToCharacter,
		read success: _Out_StringCodepointToCharacter,
	},

	--- Joins Input A and Input B with an optional separator.
	StringConcatenate: ComponentKind<StringConcatenate, _In_StringConcatenate, _Out_StringConcatenate> & {
		read inputA: _In_StringConcatenate,
		read inputB: _In_StringConcatenate,
		read output: _Out_StringConcatenate,
		read separator: _In_StringConcatenate,
	},

	--- Reports whether the input contains the search text.
	StringContains: ComponentKind<StringContains, _In_StringContains, _Out_StringContains> & {
		read caseSensitive: _In_StringContains,
		read input: _In_StringContains,
		read output: _Out_StringContains,
		read search: _In_StringContains,
	},

	--- Reports whether the input ends with the suffix.
	StringEndsWith: ComponentKind<StringEndsWith, _In_StringEndsWith, _Out_StringEndsWith> & {
		read caseSensitive: _In_StringEndsWith,
		read input: _In_StringEndsWith,
		read output: _Out_StringEndsWith,
		read suffix: _In_StringEndsWith,
	},

	--- Returns the Unicode index of the first match at or after Start, or -1 when
	--- missing.
	StringFind: ComponentKind<StringFind, _In_StringFind, _Out_StringFind> & {
		read caseSensitive: _In_StringFind,
		read input: _In_StringFind,
		read output: _Out_StringFind,
		read search: _In_StringFind,
		read start: _In_StringFind,
	},

	--- Inserts Inputs A through G into a format string.
	StringFormatText: ComponentKind<StringFormatText, _In_StringFormatText, _Out_StringFormatText> & {
		read formatString: _In_StringFormatText,
		read inputA: _In_StringFormatText,
		read inputB: _In_StringFormatText,
		read inputC: _In_StringFormatText,
		read inputD: _In_StringFormatText,
		read inputE: _In_StringFormatText,
		read inputF: _In_StringFormatText,
		read inputG: _In_StringFormatText,
		read output: _Out_StringFormatText,
	},

	--- Counts the Unicode characters in the input.
	StringLength: ComponentKind<StringLength, _In_StringLength, _Out_StringLength> & {
		read input: _In_StringLength,
		read output: _Out_StringLength,
	},

	--- Parses whole-number text without decimals or exponents and reports success.
	StringParseInt: ComponentKind<StringParseInt, _In_StringParseInt, _Out_StringParseInt> & {
		read input: _In_StringParseInt,
		read success: _Out_StringParseInt,
		read value: _Out_StringParseInt,
	},

	--- Parses numeric text into a decimal number and reports success.
	StringParseNumber: ComponentKind<StringParseNumber, _In_StringParseNumber, _Out_StringParseNumber> & {
		read input: _In_StringParseNumber,
		read success: _Out_StringParseNumber,
		read value: _Out_StringParseNumber,
	},

	--- Replaces matches from Start onward with Replacement.
	StringReplace: ComponentKind<StringReplace, _In_StringReplace, _Out_StringReplace> & {
		read caseSensitive: _In_StringReplace,
		read input: _In_StringReplace,
		read maxReplacements: _In_StringReplace,
		read output: _Out_StringReplace,
		read replacement: _In_StringReplace,
		read search: _In_StringReplace,
		read start: _In_StringReplace,
	},

	--- Splits text around a selected occurrence of a delimiter and reports whether
	--- it was found.
	StringSplit: ComponentKind<StringSplit, _In_StringSplit, _Out_StringSplit> & {
		read caseSensitive: _In_StringSplit,
		read delimiter: _In_StringSplit,
		read found: _Out_StringSplit,
		read input: _In_StringSplit,
		read left: _Out_StringSplit,
		read occurrence: _In_StringSplit,
		read right: _Out_StringSplit,
	},

	--- Reports whether the input begins with the prefix.
	StringStartsWith: ComponentKind<StringStartsWith, _In_StringStartsWith, _Out_StringStartsWith> & {
		read caseSensitive: _In_StringStartsWith,
		read input: _In_StringStartsWith,
		read output: _Out_StringStartsWith,
		read prefix: _In_StringStartsWith,
	},

	--- Extracts a number of Unicode characters starting at an index. Negative
	--- starts count from the end.
	StringSubstring: ComponentKind<StringSubstring, _In_StringSubstring, _Out_StringSubstring> & {
		read input: _In_StringSubstring,
		read length: _In_StringSubstring,
		read output: _Out_StringSubstring,
		read start: _In_StringSubstring,
	},

	--- Converts letters to lowercase.
	StringToLower: ComponentKind<StringToLower, _In_StringToLower, _Out_StringToLower> & {
		read input: _In_StringToLower,
		read output: _Out_StringToLower,
	},

	--- Converts letters to uppercase.
	StringToUpper: ComponentKind<StringToUpper, _In_StringToUpper, _Out_StringToUpper> & {
		read input: _In_StringToUpper,
		read output: _Out_StringToUpper,
	},

	--- Removes whitespace from both ends of the input.
	StringTrim: ComponentKind<StringTrim, _In_StringTrim, _Out_StringTrim> & {
		read input: _In_StringTrim,
		read output: _Out_StringTrim,
	},

	--- Flips a persistent boolean value each time an execution pulse arrives.
	Toggle: ComponentKind<Toggle, _In_Toggle, _Out_Toggle> & {
		read exec: _In_Toggle,
		read execOut: _Out_Toggle,
		read output: _Out_Toggle,
		read value: _In_Toggle,
	},

	--- Eased tween of Value toward Target over Duration. A new Target restarts from
	--- the current value.
	Tween: ComponentKind<Tween, _In_Tween, _Out_Tween> & {
		read arrived: _Out_Tween,
		read direction: _In_Tween,
		read duration: _In_Tween,
		read easing: _In_Tween,
		read target: _In_Tween,
		read value: _Out_Tween,
	},

	--- Combines either of two execution inputs into one output.
	Union: ComponentKind<Union, _In_Union, _Out_Union> & {
		read execA: _In_Union,
		read execB: _In_Union,
		read execOut: _Out_Union,
	},

	--- Adds Input A and Input B.
	MathAdd: ComponentKind<MathAdd, _In_MathAdd, _Out_MathAdd> & {
		read inputA: _In_MathAdd,
		read inputB: _In_MathAdd,
		read output: _Out_MathAdd,
	},

	--- Blends from Input A to Input B. Rotations follow the shortest path.
	MathBlend: ComponentKind<MathBlend, _In_MathBlend, _Out_MathBlend> & {
		read blend: _In_MathBlend,
		read clampAlpha: _In_MathBlend,
		read inputA: _In_MathBlend,
		read inputB: _In_MathBlend,
		read output: _Out_MathBlend,
	},

	--- Divides Input A by Input B. Dividing by zero outputs 0.
	MathDivide: ComponentKind<MathDivide, _In_MathDivide, _Out_MathDivide> & {
		read inputA: _In_MathDivide,
		read inputB: _In_MathDivide,
		read output: _Out_MathDivide,
	},

	--- Blends math values from A to B along an easing curve.
	MathEasing: ComponentKind<MathEasing, _In_MathEasing, _Out_MathEasing> & {
		read blend: _In_MathEasing,
		read direction: _In_MathEasing,
		read easing: _In_MathEasing,
		read inputA: _In_MathEasing,
		read inputB: _In_MathEasing,
		read output: _Out_MathEasing,
	},

	--- Returns the larger of Input A and Input B.
	MathMax: ComponentKind<MathMax, _In_MathMax, _Out_MathMax> & {
		read inputA: _In_MathMax,
		read inputB: _In_MathMax,
		read output: _Out_MathMax,
	},

	--- Returns the smaller of Input A and Input B. Example: Min(7, 3) outputs 3.
	MathMin: ComponentKind<MathMin, _In_MathMin, _Out_MathMin> & {
		read inputA: _In_MathMin,
		read inputB: _In_MathMin,
		read output: _Out_MathMin,
	},

	--- Returns the remainder after dividing Input A by Input B. The result keeps
	--- A's sign.
	MathModulo: ComponentKind<MathModulo, _In_MathModulo, _Out_MathModulo> & {
		read inputA: _In_MathModulo,
		read inputB: _In_MathModulo,
		read output: _Out_MathModulo,
	},

	--- Returns a wrapping remainder that follows Input B's direction instead of
	--- Input A's sign.
	MathModuloFloored: ComponentKind<MathModuloFloored, _In_MathModuloFloored, _Out_MathModuloFloored> & {
		read inputA: _In_MathModuloFloored,
		read inputB: _In_MathModuloFloored,
		read output: _Out_MathModuloFloored,
	},

	--- Multiplies Input A by Input B. Quaternions multiply by composition.
	MathMultiply: ComponentKind<MathMultiply, _In_MathMultiply, _Out_MathMultiply> & {
		read inputA: _In_MathMultiply,
		read inputB: _In_MathMultiply,
		read output: _Out_MathMultiply,
	},

	--- Subtracts Input B from Input A.
	MathSubtract: ComponentKind<MathSubtract, _In_MathSubtract, _Out_MathSubtract> & {
		read inputA: _In_MathSubtract,
		read inputB: _In_MathSubtract,
		read output: _Out_MathSubtract,
	},

	--- Outputs Input A, or Input B when Select B is true.
	Select: ComponentKind<Select, _In_Select, _Out_Select> & {
		read inputA: _In_Select,
		read inputB: _In_Select,
		read output: _Out_Select,
		read selectB: _In_Select,
	},

	--- Sends Inputs A and B to matching outputs, or swaps them when Swap is true.
	Swap: ComponentKind<Swap, _In_Swap, _Out_Swap> & {
		read inputA: _In_Swap,
		read inputB: _In_Swap,
		read output: _Out_Swap,
		read outputB: _Out_Swap,
		read swap: _In_Swap,
	},

	--- Returns the absolute value of the input. Example: -5 outputs 5.
	MathAbs: ComponentKind<MathAbs, _In_MathAbs, _Out_MathAbs> & {
		read input: _In_MathAbs,
		read output: _Out_MathAbs,
	},

	--- Limits Input to the Min to Max range. Example: clamping 12 from 0 to 10
	--- outputs 10.
	MathClamp: ComponentKind<MathClamp, _In_MathClamp, _Out_MathClamp> & {
		read input: _In_MathClamp,
		read max: _In_MathClamp,
		read min: _In_MathClamp,
		read output: _Out_MathClamp,
	},

	--- Reverses the sign of the input.
	MathNegate: ComponentKind<MathNegate, _In_MathNegate, _Out_MathNegate> & {
		read input: _In_MathNegate,
		read output: _Out_MathNegate,
	},

	--- Outputs -1 for a negative value, 0 for zero, and 1 for a positive value.
	MathSign: ComponentKind<MathSign, _In_MathSign, _Out_MathSign> & {
		read input: _In_MathSign,
		read output: _Out_MathSign,
	},

	--- Stores one wire value.
	Var: ComponentKind<Var, InputPort<Var>, _Out_Var> & {
		read value: _Out_Var,
		read varRef: _Out_Var,
	},

	--- The vector's length.
	VecMagnitude: ComponentKind<VecMagnitude, _In_VecMagnitude, _Out_VecMagnitude> & {
		read input: _In_VecMagnitude,
		read output: _Out_VecMagnitude,
	},

	--- Returns the vector's length squared.
	VecMagnitudeSquared: ComponentKind<VecMagnitudeSquared, _In_VecMagnitudeSquared, _Out_VecMagnitudeSquared> & {
		read input: _In_VecMagnitudeSquared,
		read output: _Out_VecMagnitudeSquared,
	},

	--- Multiplies every vector component by a number.
	VecScale: ComponentKind<VecScale, _In_VecScale, _Out_VecScale> & {
		read input: _In_VecScale,
		read output: _Out_VecScale,
		read scalar: _In_VecScale,
	},

	--- Turns a nonzero vector into a length-1 vector pointing the same way.
	VecNormalize: ComponentKind<VecNormalize, _In_VecNormalize, _Out_VecNormalize> & {
		read input: _In_VecNormalize,
		read output: _Out_VecNormalize,
	},

	--- Returns the straight-line distance between two positions.
	VecDistance: ComponentKind<VecDistance, _In_VecDistance, _Out_VecDistance> & {
		read inputA: _In_VecDistance,
		read inputB: _In_VecDistance,
		read output: _Out_VecDistance,
	},

	--- Returns squared distance between two positions.
	VecDistanceSquared: ComponentKind<VecDistanceSquared, _In_VecDistanceSquared, _Out_VecDistanceSquared> & {
		read inputA: _In_VecDistanceSquared,
		read inputB: _In_VecDistanceSquared,
		read output: _Out_VecDistanceSquared,
	},

	--- Measures how two vectors align.
	VecDotProduct: ComponentKind<VecDotProduct, _In_VecDotProduct, _Out_VecDotProduct> & {
		read inputA: _In_VecDotProduct,
		read inputB: _In_VecDotProduct,
		read output: _Out_VecDotProduct,
	},

	--- Returns a vector perpendicular to both inputs.
	VecCrossProduct: ComponentKind<VecCrossProduct, _In_VecCrossProduct, _Out_VecCrossProduct> & {
		read inputA: _In_VecCrossProduct,
		read inputB: _In_VecCrossProduct,
		read output: _Out_VecCrossProduct,
	},
}


-- REPL

--- Context available as `ctx` in the Luau REPL, populated from the player running
--- the command.
declare extern type ReplContext with
	--- The calling player's character, or nil if they don't have one.
	read me: Character?

	--- The player running the command, or nil when run from the server console.
	read player: Player?

	--- The brick under the caller's crosshair, or nil.
	read targetBrick: Brick?

	--- The entity under the caller's crosshair, or nil.
	read targetEntity: Entity?
end

declare ctx: ReplContext

--- Writes values to the Luau output log as one line, separated by tabs.
--- A package's lines start with its name.
--- @param ... The values to write.
declare print: (...any) -> ()

--- Broadcasts values to game chat and writes them to the Luau output log.
--- @param ... The values to broadcast.
declare announce: (...any) -> ()

--- Resolves localized text for the current mod in the active language, optionally formatting named placeholders.
--- @param key Its key, unique in the mod (cannot start with '$').
--- @param source The source text in the mod's authored language.
--- @param args Optional table of named format arguments.
--- @return The resolved and formatted string.
declare LOCTEXT: (key: string, source: string, args: { [string]: string | number | boolean }?) -> string

--- Replaces an existing function on a module table (including frozen cross-package exports) with the function returned by make.
--- Layers stack in package load order and rebuild automatically on hot reload.
--- @param target The module table or sub-table owning the function.
--- @param name The function's key on target; must already hold a function.
--- @param make Called with the previous function and must return the replacement function.
declare Wrap: (target: any, name: string, make: (parent: any) -> any) -> ()

