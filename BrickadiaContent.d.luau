-- Brickadia Luau content API: the define stage

--- Localized text returned by LOCTEXT, NSLOCTEXT, or LOCTABLE.
declare extern type Text with
	--- The namespace LOCTEXT or NSLOCTEXT was given.
	read namespace: string?
	--- The key LOCTEXT, NSLOCTEXT, or LOCTABLE was given.
	read key: string?
	--- The untranslated text LOCTEXT or NSLOCTEXT was given.
	read source: string?
	--- The string table LOCTABLE was given.
	read table: AssetId<StringTable>?
end

--- Creates localized text scoped to the current mod's namespace (not usable in base).
--- @param key Its key, unique in the mod (cannot start with '$').
--- @param source The source text in the mod's authored language.
--- @return The text.
declare LOCTEXT: (key: string, source: string) -> Text

--- Creates localized text. Shipped base packages require string literals; user mods may pass expressions.
--- @param namespace The text's namespace.
--- @param key Its key, unique in the namespace.
--- @param source The untranslated text.
--- @return The text.
declare NSLOCTEXT: (namespace: string, key: string, source: string) -> Text

--- Creates localized text referencing an entry in a string table.
--- @param table The string table's asset ID.
--- @param key The entry's key in the string table.
--- @return The localized text.
declare LOCTABLE: (table: AssetId<StringTable>, key: string) -> Text

--- Marker type representing a AimOffsetBlendSpace asset for
--- `AssetId<AimOffsetBlendSpace>`. Used only for type checking; no runtime value
--- has this type.
declare extern type AimOffsetBlendSpace with
end

--- Marker type representing a AnimInstance asset for `AssetId<AnimInstance>`. Used
--- only for type checking; no runtime value has this type.
declare extern type AnimInstance with
end

--- Marker type representing a AnimMontage asset for `AssetId<AnimMontage>`. Used
--- only for type checking; no runtime value has this type.
declare extern type AnimMontage with
end

--- Marker type representing a AnimSequence asset for `AssetId<AnimSequence>`. Used
--- only for type checking; no runtime value has this type.
declare extern type AnimSequence with
end

--- Marker type representing a BRWeaponAmmoWidget asset for
--- `AssetId<BRWeaponAmmoWidget>`. Used only for type checking; no runtime value has
--- this type.
declare extern type BRWeaponAmmoWidget with
end

--- Marker type representing a CameraShakeBase asset for `AssetId<CameraShakeBase>`.
--- Used only for type checking; no runtime value has this type.
declare extern type CameraShakeBase with
end

--- Marker type representing a CurveFloat asset for `AssetId<CurveFloat>`. Used only
--- for type checking; no runtime value has this type.
declare extern type CurveFloat with
end

--- Marker type representing a MaterialInterface asset for
--- `AssetId<MaterialInterface>`. Used only for type checking; no runtime value has
--- this type.
declare extern type MaterialInterface with
end

--- Marker type representing a NiagaraSystem asset for `AssetId<NiagaraSystem>`.
--- Used only for type checking; no runtime value has this type.
declare extern type NiagaraSystem with
end

--- Marker type representing a ParticleSystem asset for `AssetId<ParticleSystem>`.
--- Used only for type checking; no runtime value has this type.
declare extern type ParticleSystem with
end

--- Marker type representing a PhysicsAsset asset for `AssetId<PhysicsAsset>`. Used
--- only for type checking; no runtime value has this type.
declare extern type PhysicsAsset with
end

--- Marker type representing a SkeletalMesh asset for `AssetId<SkeletalMesh>`. Used
--- only for type checking; no runtime value has this type.
declare extern type SkeletalMesh with
end

--- Marker type representing a SoundAttenuation asset for
--- `AssetId<SoundAttenuation>`. Used only for type checking; no runtime value has
--- this type.
declare extern type SoundAttenuation with
end

--- Marker type representing a SoundBase asset for `AssetId<SoundBase>`. Used only
--- for type checking; no runtime value has this type.
declare extern type SoundBase with
end

--- Marker type representing a StaticMesh asset for `AssetId<StaticMesh>`. Used only
--- for type checking; no runtime value has this type.
declare extern type StaticMesh with
end

--- Marker type representing a StringTable asset for `AssetId<StringTable>`. Used
--- only for type checking; no runtime value has this type.
declare extern type StringTable with
end

--- Marker type representing a Texture2D asset for `AssetId<Texture2D>`. Used only
--- for type checking; no runtime value has this type.
declare extern type Texture2D with
end

--- The ID of a content definition or of an asset, written as package:name with the
--- name in lower case, such as base:weapons/pistol.
export type AssetId<T> = string

--- The functions of one content type's namespace, such as Content.Emote.
export type ContentType<T> = {
	--- Defines id from fields and returns the live definition table. Omitted fields keep their defaults. IDs start with the defining package's name and a colon.
	--- @param id The definition's ID.
	--- @param fields The definition's initial fields.
	--- @return The live definition table.
	Define: (id: AssetId<T>, fields: T) -> T,
	--- Returns the live definition of id, or nil.
	--- @param id The definition's ID.
	--- @return The live definition table, or nil.
	Get: (id: AssetId<T>) -> T?,
	--- Deep-copies a definition to a new ID as an independent copy (not derived from `from`). Resets `abstract` to `false`. `Content.BrickAsset.Copy` also accepts built-in brick IDs.
	--- @param from The source definition's ID.
	--- @param to The new definition's ID.
	--- @param changes Optional fields to override on the copy. Struct fields merge recursively and entries in `fields` merge by name; all other fields replace.
	--- @return The copied definition table.
	Copy: (from: AssetId<T>, to: AssetId<T>, changes: T?) -> T,
	--- Creates a derived definition that inherits from `parent` and merges `changes` into it. Resets `abstract` to `false`. Inherited fields carry over, and `changes.fields` adds new fields or overrides attributes of inherited ones. `Content.BrickAsset.Derive` also accepts built-in brick IDs.
	--- @param parent The parent definition's ID.
	--- @param id The new definition's ID.
	--- @param changes Fields to override on the derived definition.
	--- @return The derived definition table.
	Derive: (parent: AssetId<T>, id: AssetId<T>, changes: T) -> T,
	--- Removes a definition.
	--- @param id The definition's ID.
	Remove: (id: AssetId<T>) -> (),
	--- Returns an iterator over a snapshot of all definitions in sorted ID order, yielding `(id, definition)`.
	--- @return An iterator yielding each ID and its live definition table.
	All: () -> () -> (AssetId<T>, T),
}

--- How bots decide to use and fire a weapon.
export type WeaponClass = "Rifle" | "SingleShot" | "Sword" | "Throwable"

--- Enumerates extrapolation options.
export type RichCurveExtrapolation = "RCCE_Cycle" | "RCCE_CycleWithOffset" | "RCCE_Oscillate" | "RCCE_Linear" | "RCCE_Constant" | "RCCE_None"

--- Method of interpolation between this key and the next.
export type RichCurveInterpMode = "RCIM_Linear" | "RCIM_Constant" | "RCIM_Cubic" | "RCIM_None"

--- How curve tangents are computed when `interpMode` is `"RCIM_Cubic"`.
export type RichCurveTangentMode = "RCTM_Auto" | "RCTM_User" | "RCTM_Break" | "RCTM_None" | "RCTM_SmartAuto"

--- Enumerates tangent weight modes.
export type RichCurveTangentWeightMode = "RCTWM_WeightedNone" | "RCTWM_WeightedArrive" | "RCTWM_WeightedLeave" | "RCTWM_WeightedBoth"

--- How projectiles and their explosions are synchronized across clients.
export type WeaponProjectileReplicationMode = "AcceleratedPredictedRPC" | "AcceleratedRPC" | "ReplicatedActor"

--- Possible ammo usage modes for weapons.
export type WeaponResourceUsageOverride = "Default" | "InfinitePlayerSupply" | "InfiniteWeaponSupply"

--- How to change some resource.
export type WeaponResourceChangeType = "Set" | "Add" | "PlayerSet" | "PlayerAdd" | "Transfer"

--- Possible player inputs that can be passed to the weapon each prediction frame.
export type WeaponInput = "PrimaryFire" | "SecondaryFire" | "Reload" | "Inspect"

--- Comparison operators available for float transition conditions.
export type WeaponStateTransitionOpFloat = "<" | ">="

--- Comparison operators available for integer transition conditions.
export type WeaponStateTransitionOpInteger = "==" | "~=" | ">" | "<" | ">=" | "<="

--- A registered Brickadia permission tag name (e.g. `"BR.Permission.TP"`).
export type Permission = "BR.Permission.MultiClient" | "BR.Permission.Fly" | "BR.Permission.Fly.Ghost" | "BR.Permission.Flashlight" | "BR.Permission.SelfDestruct" | "BR.Permission.Sprint" | "BR.Permission.FreezeCamera" | "BR.Permission.GrabObjects" | "BR.Permission.SpawnItems" | "BR.Permission.DeleteItems" | "BR.Permission.MoveItems" | "BR.Permission.DropItems" | "BR.Permission.SpawnBricks" | "BR.Permission.EditServerSettings" | "BR.Permission.EditEnvironment" | "BR.Permission.EditTerrainSettings" | "BR.Permission.ClearTerrain" | "BR.Permission.EditRoles" | "BR.Permission.GrantRoles" | "BR.Permission.Kick" | "BR.Permission.Ban" | "BR.Permission.TP" | "BR.Permission.TP.Others" | "BR.Permission.Chat" | "BR.Permission.VoiceChat" | "BR.Permission.AlwaysSwitchTeam" | "BR.Permission.EditGameMode" | "BR.Permission.BuilderMode" | "BR.Permission.KillBots" | "BR.Permission.LoadWorld" | "BR.Permission.LoadWorld.FromServer" | "BR.Permission.ManageServerWorldFiles" | "BR.Permission.InstallMods" | "BR.Permission.SaveWorldWithoutBuilding" | "BR.Permission.AlwaysSave" | "BR.Permission.Building" | "BR.Permission.ClearBricks" | "BR.Permission.ClearBricks.Others" | "BR.Permission.FreezeEntities" | "BR.Permission.FreezeEntities.Others" | "BR.Permission.IgnoreTrust" | "BR.Permission.Building.EditPublic" | "BR.Permission.Building.XRay" | "BR.Permission.Building.BuildOutsideBuildZones" | "BR.Permission.PlaceAdminGates" | "BR.Permission.Prefabs" | "BR.Permission.Prefabs.LoadFromClient" | "BR.Permission.BuildLimitBypass.Prefabs" | "BR.Permission.BuildLimitBypass.PrefabTimeout" | "BR.Permission.Building.Selector" | "BR.Permission.BuildLimitBypass.Selector" | "BR.Permission.BuildLimitBypass.SelectorTimeout" | "BR.Permission.PreserveOwnership" | "BR.Permission.Building.Selector.Split" | "BR.Permission.Building.Selector.Group" | "BR.Permission.Building.Applicator" | "BR.Permission.BuildLimitBypass.Applicator" | "BR.Permission.Building.Applicator.EditBricks" | "BR.Permission.Building.Applicator.EditEntities" | "BR.Permission.Building.MarkIndestructible" | "BR.Permission.Building.Resizer" | "BR.Permission.Building.Manipulator" | "BR.Permission.Building.Connector" | "BR.Permission.Building.Connector.EditWires" | "BR.Permission.Building.Placer" | "BR.Permission.Building.Placer.PlaceBricks" | "BR.Permission.Building.Placer.PlaceEntities" | "BR.Permission.BuildLimitBypass.PlaceBricks" | "BR.Permission.BuildLimitBypass.PlaceEntities" | "BR.Permission.BuildLimitBypass.BrickSize" | "BR.Permission.BuildLimitBypass.PlaceDistance" | "BR.Permission.BuildLimitBypass.EntityCount" | "BR.Permission.Building.Placer.DeleteBricks" | "BR.Permission.Building.Placer.DeleteEntities" | "BR.Permission.Building.Placer.ResizePlace" | "BR.Permission.Building.Placer.ResizePlace.SwitchAxis" | "BR.Permission.Building.Placer.PlaceFloating" | "BR.Permission.Building.Placer.PlaceLocked" | "BR.Permission.Building.Placer.FollowMode" | "BR.Permission.Building.Placer.PrecisionMode" | "BR.Permission.Building.Placer.PickObjects" | "BR.Permission.Building.Placer.PickColors" | "BR.Permission.BuildOnOthersGrids" | "BR.Permission.Building.Hammer" | "BR.Permission.Building.Hammer.DeleteBricks" | "BR.Permission.Building.Hammer.DeleteEntities" | "BR.Permission.Building.Painter" | "BR.Permission.Building.Painter.PaintBricks" | "BR.Permission.Building.Painter.PaintBricks.Fill" | "BR.Permission.Building.Drill" | "BR.Permission.Building.Drill.Pull" | "BR.Permission.Building.Drill.Push" | "BR.Permission.Building.Drill.Flatten" | "BR.Permission.Building.Drill.Smooth" | "BR.Permission.Building.Drill.PlaceInAir" | "BR.Permission.Building.Drill.Roughen" | "BR.Permission.Building.Drill.Crease" | "BR.Permission.Building.Drill.Sharp" | "BR.Permission.Building.Drill.Pinch" | "BR.Permission.Building.Drill.Wipe" | "BR.Permission.Building.Drill.Shape" | "BR.Permission.Building.Painter.PaintTerrain" | "BR.Permission.Building.ViewHiddenBricks" | "BR.Permission.ExecuteLua" | "BR.Permission.SweepEntities" | "BR.Permission.SweepEntities.Others" | "BR.Permission.SweepEntities.OtherPlayers"

--- A collision profile name configured in the project's collision settings (e.g.
--- `"Projectile"`, `"MeleeSweepCollider"`).
export type CollisionProfile = "NoCollision" | "BlockAll" | "OverlapAll" | "BlockAllDynamic" | "OverlapAllDynamic" | "IgnoreOnlyPawn" | "OverlapOnlyPawn" | "Pawn" | "Spectator" | "CharacterMesh" | "PhysicsActor" | "Destructible" | "InvisibleWall" | "InvisibleWallDynamic" | "Trigger" | "Ragdoll" | "Vehicle" | "UI" | "Projectile" | "BrickStatic" | "Pickup" | "Drop" | "WaterVolume" | "WaterBodyCollision" | "Weapon" | "BrickDynamicComplex" | "BrickMicrochipComplex" | "MeleeSweepCollider" | "MeleeSweepCollider_HitWorld" | "CharacterOverlapDetection" | "PhysicsEntity" | "BrickDebrisFull" | "BrickDebrisLight"

--- A three-dimensional vector with signed 32-bit integer components.
export type Vector3i = {
	--- The X component.
	x: number?,
	--- The Y component.
	y: number?,
	--- The Z component.
	z: number?,
}

--- Explicit physical wire port override on a script-defined brick asset.
export type ScriptBrickWirePort = {
	--- Name of the wire port's property on the component.
	name: string?,
	--- Position of the wire port in the brick's local space.
	position: Vector3?,
	--- Normal of the wire port in the brick's local space. For all ports this
	--- should point outwards, away from the port. It will be flipped for inputs
	--- automatically. Zero value creates a dynamic axis aligned direction (like the
	--- omniport).
	normal: Vector3?,
	--- Optional component ID or native script name owning this port; defaults to
	--- the first default component.
	component: string?,
	--- Names of alternative ports that go here, displayed instead of the normal one
	--- if the user is dragging a port with a matching type.
	alternativeNames: { string }?,
}

--- A three-dimensional vector with double-precision components.
export type Vector3 = {
	--- The X component.
	x: number?,
	--- The Y component.
	y: number?,
	--- The Z component.
	z: number?,
}

--- A three-dimensional rotation stored as pitch, yaw, and roll angles in degrees.
export type Rotator = {
	--- The rotation around the Y axis, in degrees.
	pitch: number?,
	--- The rotation around the Z axis, in degrees.
	yaw: number?,
	--- The rotation around the X axis, in degrees.
	roll: number?,
}

--- A two-dimensional vector with double-precision components.
export type Vector2 = {
	--- The X component.
	x: number?,
	--- The Y component.
	y: number?,
}

--- A linear RGBA color with floating-point channels.
export type Color = {
	--- The linear red channel.
	r: number?,
	--- The linear green channel.
	g: number?,
	--- The linear blue channel.
	b: number?,
	--- The linear alpha channel.
	a: number?,
}

--- An sRGB color as a hex string (RGB, RGBA, RRGGBB, or RRGGBBAA, with optional
--- leading #) or a table of 0-255 channels.
export type ByteColor = string | {
	--- The red channel, from 0 through 255.
	r: number?,
	--- The green channel, from 0 through 255.
	g: number?,
	--- The blue channel, from 0 through 255.
	b: number?,
	--- The alpha channel, from 0 through 255.
	a: number?,
}

--- The materials a pickup is drawn with: enabled or disabled, and still or spinning
--- and bobbing.
export type PickupMaterialCollection = {
	--- Material used when the pickup is enabled and stationary.
	defaultMaterial: AssetId<MaterialInterface>?,
	--- Material used when the pickup is disabled and stationary.
	defaultDisabledMaterial: AssetId<MaterialInterface>?,
	--- Material used when the pickup is enabled with spin/bob animation.
	spinBobMaterial: AssetId<MaterialInterface>?,
	--- Material used when the pickup is disabled with spin/bob animation.
	spinBobDisabledMaterial: AssetId<MaterialInterface>?,
}

--- Resources picked up from a weapon or resource pickup.
export type WeaponResourcePickup = {
	--- Weapon resource for this pickup. Must be a player one.
	resource: AssetId<WeaponResource>,
	--- How much of the weapon resource you're picking up.
	amount: number?,
}

--- An ammo counter a weapon shows on the HUD: its widget and the resource it
--- counts.
export type WeaponAmmoCounter = {
	--- What widget type to use. If not set, the default type gets used.
	widgetType: AssetId<BRWeaponAmmoWidget>?,
	--- What resource to show.
	resource: AssetId<WeaponResource>,
	--- Whether to center the player or weapon supply.
	usePlayerResource: boolean?,
}

--- Configuration struct for bots handling this weapon
export type WeaponBotConfig = {
	--- How bots use this weapon.
	weaponClass: WeaponClass?,
	--- Minimum shoot/attack range in cm, <0 to disable.
	minAttackRange: number?,
	--- Maximum shoot/attack range in cm, <0 to disable.
	maxAttackRange: number?,
	--- Shooting time in seconds before the bot requests a reload.
	reloadTimer: number?,
	--- Minimum time in seconds the bot keeps the fire button pressed (for charged
	--- weapons like bows); <0 to disable.
	minChargeTime: number?,
}

--- A box that melee states sweep along with the weapon mesh.
export type WeaponMeleeCollider = {
	--- Melee states sweep the colliders whose tag matches their `colliderTag`.
	tag: string?,
	--- Socket or bone of the weapon mesh the box follows; None follows the mesh
	--- itself.
	socket: string?,
	--- Center of the box relative to the socket, in cm.
	location: Vector3?,
	--- Rotation of the box relative to the socket, in degrees.
	rotation: Rotator?,
	--- Half size of the box in cm, before the weapon's scale at the socket.
	extent: Vector3?,
	--- The sweep's channel. Its responses decide what the sweep hits; overlaps
	--- count as blocks.
	collisionProfile: CollisionProfileName?,
}

--- A named collision profile, such as "Projectile".
export type CollisionProfileName = CollisionProfile | {
	--- The collision profile's name.
	name: CollisionProfile?,
}

--- A point light without shadows on the mesh of a weapon or projectile.
export type WeaponAttachedLight = {
	--- Where the light is, relative to the mesh.
	location: Vector3?,
	--- Tint color of the point light.
	color: ByteColor?,
	--- Brightness of the point light.
	intensity: number?,
	--- Attenuation radius of the point light, in cm.
	radius: number?,
	--- Length of the capsule light source in cm (0 for a point source).
	sourceLength: number?,
}

--- A particle effect on the mesh of a weapon.
export type WeaponAttachedParticles = {
	--- The particle system asset to spawn.
	template: AssetId<ParticleSystem>,
	--- Where the effect is, relative to the mesh.
	location: Vector3?,
}

--- A sound that plays at a weapon or projectile as soon as it spawns.
export type WeaponAttachedSound = {
	--- The sound asset to play.
	sound: AssetId<SoundBase>,
	--- Volume multiplier applied to the sound.
	volume: number?,
	--- Pitch multiplier applied to the sound.
	pitch: number?,
	--- Replaces the sound's own attenuation when set.
	attenuation: AssetId<SoundAttenuation>?,
	--- Where the sound is, relative to what it is attached to.
	location: Vector3?,
}

--- A float curve defined either by an external curve asset or inline curve keys.
export type RuntimeFloatCurve = {
	--- An external curve asset to sample instead of inline curve data.
	externalCurve: AssetId<CurveFloat>?,
	--- Inline float curve keyframes used when no external curve is set.
	editorCurveData: RichCurve?,
}

--- A rich, editable float curve
export type RichCurve = {
	--- Default value
	defaultValue: number?,
	--- Pre-infinity extrapolation state
	preInfinityExtrap: RichCurveExtrapolation?,
	--- Post-infinity extrapolation state
	postInfinityExtrap: RichCurveExtrapolation?,
	--- Sorted array of keys
	keys: { RichCurveKey }?,
}

--- One key in a rich, editable float curve
export type RichCurveKey = {
	--- Interpolation mode between this key and the next
	interpMode: RichCurveInterpMode?,
	--- Mode for tangents at this key
	tangentMode: RichCurveTangentMode?,
	--- If either tangent at this key is 'weighted'
	tangentWeightMode: RichCurveTangentWeightMode?,
	--- Time at this key
	time: number?,
	--- Value at this key
	value: number?,
	--- If RCIM_Cubic, the arriving tangent at this key
	arriveTangent: number?,
	--- If RCTWM_WeightedArrive or RCTWM_WeightedBoth, the weight of the left
	--- tangent
	arriveTangentWeight: number?,
	--- If RCIM_Cubic, the leaving tangent at this key
	leaveTangent: number?,
	--- If RCTWM_WeightedLeave or RCTWM_WeightedBoth, the weight of the right
	--- tangent
	leaveTangentWeight: number?,
}

--- State machine's slot for declaring how and what resources it uses.
export type WeaponResourceSlot = {
	--- The weapon resource this slot holds. Leave unset to leave the slot unused.
	resource: AssetId<WeaponResource>?,
	--- Min value for how much of the resource the weapon can have at once.
	min: number?,
	--- Max value for how much of the resource the weapon can have at once.
	max: number?,
	--- Value the weapon starts with. For a player resource, this is how much you
	--- pick up with the weapon.
	starting: number?,
	--- Whether people picking up the weapon from a pickup get this starting
	--- resource value when it's a player resource.
	pickupGivesStarting: boolean?,
	--- Whether starting ammo on first pickup gets loaded into the weapon. If not,
	--- the player gets it instead.
	loadStarting: boolean?,
}

--- A state in a weapon state machine, with optional behavior, animations, sound,
--- and transitions.
export type WeaponState = {
	--- The name of the state is used to look it up for initializing transitions.
	name: string,
	--- An animation montage to play on the weapon mesh when entering this state.
	weaponAnimation: AssetId<AnimMontage>?,
	--- Play rate multiplier for `weaponAnimation`.
	weaponAnimationPlayRate: number?,
	--- An animation montage to play on the player mesh when entering this state.
	playerAnimation: AssetId<AnimMontage>?,
	--- Play rate multiplier for `playerAnimation`.
	playerAnimationPlayRate: number?,
	--- A sound to play on the weapon when entering this state.
	weaponSound: AssetId<SoundBase>?,
	--- Exactly which bone the weapon sound should play on. Usually muzzle.
	weaponSoundBone: string?,
	--- A camera shake class to play on the client when entering this state.
	cameraShake: AssetId<CameraShakeBase>?,
	--- Whether the weapon can be suspended (i.e. swapped away) while in this state.
	allowSuspending: boolean?,
	--- Behaviors to run while this state is active, in order.
	behaviors: { WeaponStateBehavior }?,
	--- The transitions out of this state. Of those that pass, the one that takes
	--- the shortest time wins. Of several that take the same time, the first in the
	--- list wins.
	transitions: { WeaponStateTransition }?,
}

--- An amount of a weapon resource to add, set, or transfer.
export type WeaponResourceChange = {
	--- The weapon resource to modify.
	resource: AssetId<WeaponResource>,
	--- The amount to apply (negative values subtract for Add/PlayerAdd).
	amount: number?,
	--- How to apply `amount` to the weapon or player resource pool.
	changeType: WeaponResourceChangeType?,
}

--- What a melee state does when its colliders overlap something.
export type WeaponMeleeOverlapResponse = {
	--- Whether to trigger transitions that evaluate the state trigger.
	triggerTransitions: boolean?,
	--- Ignore the hit target for the rest of the current swing so it is only hit
	--- once.
	addActorToIgnore: boolean?,
	--- Explosion to spawn.
	explosion: AssetId<Explosion>?,
	--- How long to pause the weapon for; 0 to disable.
	freezeFrameDuration: number?,
}

--- What a melee state does when its colliders overlap something that takes damage.
export type WeaponMeleeOverlapResponseDamageable = {
	--- Whether to trigger transitions that evaluate the state trigger.
	triggerTransitions: boolean?,
	--- Ignore the hit target for the rest of the current swing so it is only hit
	--- once.
	addActorToIgnore: boolean?,
	--- Explosion to spawn.
	explosion: AssetId<Explosion>?,
	--- How long to pause the weapon for; 0 to disable.
	freezeFrameDuration: number?,
	--- The damage type to use for direct hits.
	damageType: AssetId<DamageType>?,
	--- Damage done by this melee attack.
	damage: number?,
	--- Whether this state can do a backstab.
	canBackstab: boolean?,
	--- The damage type to use for backstabs.
	backstabDamageType: AssetId<DamageType>?,
	--- Damage done for backstabs.
	backstabDamage: number?,
	--- Angular tolerance for counting a hit as a backstab (0 = 0 deg, 0.25 = 45
	--- deg, 0.5 = 90 deg, 1 = 180 deg), measured from the attacker's position
	--- relative to the victim's facing direction.
	backstabLeeway: number?,
}

--- A transition from one weapon state to another, specifying the target state and
--- the conditions required to enter it.
export type WeaponStateTransition = {
	--- Name of the state it leads to.
	target: string,
	--- Conditions that must all be met to take this transition.
	conditions: WeaponStateTransitionConditions?,
}

--- Conditions that must all be met for a weapon state transition to trigger.
--- Omitted conditions are ignored.
export type WeaponStateTransitionConditions = {
	--- Inputs that must all be held.
	inputsPressed: { WeaponInput }?,
	--- Inputs that must all be up.
	inputsReleased: { WeaponInput }?,
	--- Chance from 0 to 1 that the transition is taken once all other conditions
	--- hold. Transitions are tried in order.
	randomChance: number?,
	--- The state's behaviour must have asked for the transition.
	stateTrigger: boolean?,
	--- Compares the time spent in the state, in seconds.
	time: WeaponStateTransitionConditionFloat?,
	--- Compare resources of the weapon or of its wielder.
	resources: { WeaponStateTransitionConditionResource }?,
}

--- A transition condition for float values, consisting of an operator and a right
--- operand.
export type WeaponStateTransitionConditionFloat = {
	--- The operator to use for the comparison.
	op: WeaponStateTransitionOpFloat,
	--- The constant value to compare with.
	value: number,
}

--- A transition condition that compares how much of a resource the weapon or its
--- wielder has.
export type WeaponStateTransitionConditionResource = {
	--- Resource to compare.
	resource: AssetId<WeaponResource>,
	--- The operator to use for the comparison.
	op: WeaponStateTransitionOpInteger,
	--- The constant value to compare with.
	value: number,
	--- Whether to use the player value instead of the weapon's. Fails when the
	--- resource has no player pool.
	usePlayerValue: boolean?,
}

--- Parameters used to compute radial damage
export type RadialDamageParams = {
	--- Max damage done
	baseDamage: number?,
	--- Damage will not fall below this if within range
	minimumDamage: number?,
	--- Within `innerRadius`, deals full damage.
	innerRadius: number?,
	--- Outside `outerRadius`, deals no damage.
	outerRadius: number?,
	--- Describes amount of exponential damage falloff
	damageFalloff: number?,
}

--- Modifies weapon or player resource pools when the state is entered.
export type WeaponStateBehaviorChangeResources = {
	type: "ChangeResources",
	--- Skips applying `resourcesToChange` while the wielder has the Infinite Ammo
	--- rule active.
	respectInfiniteAmmo: boolean?,
	--- Resource changes to apply when entering this state.
	resourcesToChange: { WeaponResourceChange }?,
}

--- Clears the weapon's locked homing target when the state is exited.
export type WeaponStateBehaviorClearTargetLock = {
	type: "ClearTargetLock",
}

--- A weapon state behavior that damages the wielder when the state is entered, or
--- heals them with a negative amount.
export type WeaponStateBehaviorDamageOrHeal = {
	type: "DamageOrHeal",
	--- Amount of damage to deal, or, if negative, heal.
	damage: number?,
	--- Whether the amount of damage dealt scales with the scale of the item.
	damageScalesWithItemScale: boolean?,
}

--- A firing state behavior that uses hitscans for each shot.
export type WeaponStateBehaviorFireHitscan = {
	type: "FireHitscan",
	--- The name of the muzzle socket to fire from.
	muzzleSocket: string?,
	--- Number of projectiles/traces fired simultaneously on each shot (for example,
	--- shotgun pellets).
	numberOfShots: number?,
	--- Cone angle for random spread, in degrees.
	spreadConeAngle: number?,
	--- Whether random spread is biased towards the center.
	spreadBiasedTowardsCenter: boolean?,
	--- Whether to spawn the weapon's secondaryExplosion instead of defaultExplosion
	--- when behavior explosion overrides are unset.
	useSecondaryExplosion: boolean?,
	--- Optional explosion override on hitting a damageable object; when unset, uses
	--- the weapon's explosion.
	hitExplosion: AssetId<Explosion>?,
	--- Optional explosion override on hitting a damageable object with a headshot.
	headshotExplosion: AssetId<Explosion>?,
	--- Optional explosion override on hitting a non-damageable object; when unset,
	--- uses the weapon's explosion.
	missExplosion: AssetId<Explosion>?,
	--- Particle system to spawn.
	tracerSystem: AssetId<NiagaraSystem>?,
	--- The damage type to use for direct hits.
	directDamageType: AssetId<DamageType>?,
	--- How much damage to deal to direct hits.
	directDamage: number?,
	--- The damage type to use for headshot hits.
	headshotDamageType: AssetId<DamageType>?,
	--- How much damage to deal to headshot hits.
	headshotDamage: number?,
	--- How far to trace for hits from the muzzle.
	traceLength: number?,
	--- If true, excludes directly hit targets from radial damage caused by
	--- explosions.
	excludeDirectHitsFromExplosions: boolean?,
	--- If set to true, will spawn the miss explosion in mid air at the end of the
	--- trace if nothing was hit.
	spawnExplosionOnTraceMiss: boolean?,
	--- Whether to trace against complex collision.
	traceComplex: boolean?,
}

--- A firing state behavior that uses projectiles for each shot.
export type WeaponStateBehaviorFireProjectile = {
	type: "FireProjectile",
	--- The name of the muzzle socket to fire from.
	muzzleSocket: string?,
	--- Number of projectiles/traces fired simultaneously on each shot (for example,
	--- shotgun pellets).
	numberOfShots: number?,
	--- Cone angle for random spread, in degrees.
	spreadConeAngle: number?,
	--- Whether random spread is biased towards the center.
	spreadBiasedTowardsCenter: boolean?,
	--- Optional projectile override; when unset, uses the weapon's
	--- defaultProjectile or secondaryProjectile.
	overrideProjectile: AssetId<Projectile>?,
	--- Whether to fire the weapon's secondaryProjectile instead of
	--- defaultProjectile when overrideProjectile is unset.
	useSecondaryProjectile: boolean?,
	--- Whether to apply the currently set homing target.
	applyHomingTarget: boolean?,
}

--- Sweeps melee colliders on the weapon and applies hit responses.
export type WeaponStateBehaviorMelee = {
	type: "Melee",
	--- Sweeps the weapon's melee colliders with this tag.
	colliderTag: string?,
	--- Whether to trace against complex collision.
	traceComplex: boolean?,
	--- What to do when overlapping something that cannot take damage.
	surfaceHitResponse: WeaponMeleeOverlapResponse?,
	--- What to do when overlapping something that can take damage.
	hitResponse: WeaponMeleeOverlapResponseDamageable?,
}

--- A weapon state behavior that pushes the wielder when the state is entered.
--- Impulses are in the frame of the wielder's control yaw: X forward, Y right, Z
--- up.
export type WeaponStateBehaviorPushWielder = {
	type: "PushWielder",
	--- Impulse while the wielder is moving on ground.
	impulseGrounded: Vector3?,
	--- Impulse while the wielder is not moving on ground.
	impulseAirborne: Vector3?,
	--- Whether the impulse is a velocity change, ignoring the wielder's mass.
	velocityChange: boolean?,
}

--- A weapon state behavior that reloads ammo if left uninterrupted for enough time.
export type WeaponStateBehaviorReload = {
	type: "Reload",
	--- How long the state needs to run for the reload to succeed. Leaving the state
	--- early cancels the reload.
	reloadTime: number?,
	--- Resource changes applied when the reload finishes.
	resourcesToChange: { WeaponResourceChange }?,
}

--- A weapon state behavior that removes the weapon from the inventory.
export type WeaponStateBehaviorRemoveFromInventory = {
	type: "RemoveFromInventory",
}

--- Designates a homing target under the wielder's crosshair when the state is
--- entered.
export type WeaponStateBehaviorTargetLock = {
	type: "TargetLock",
	--- Maximum trace distance in centimeters when locking onto a target.
	maxRange: number?,
	--- Distance tolerance in centimeters for the targeting cursor's line-of-sight
	--- check.
	lineOfSightTolerance: number?,
}

--- Raises Weapon.Triggered on the server when the state is entered.
export type WeaponStateBehaviorTriggerEvent = {
	type: "TriggerEvent",
	--- Event name passed to Weapon.Triggered handlers and matched by { event = ...
	--- } filters.
	eventName: string?,
}

--- Union of all WeaponStateBehavior table variants, selected by the `type` field.
export type WeaponStateBehavior = WeaponStateBehaviorChangeResources | WeaponStateBehaviorClearTargetLock | WeaponStateBehaviorDamageOrHeal | WeaponStateBehaviorFireHitscan | WeaponStateBehaviorFireProjectile | WeaponStateBehaviorMelee | WeaponStateBehaviorPushWielder | WeaponStateBehaviorReload | WeaponStateBehaviorRemoveFromInventory | WeaponStateBehaviorTargetLock | WeaponStateBehaviorTriggerEvent

--- Allowed type names for ScriptFieldSpec.type, or a Content.Struct ID
--- (AssetId<Struct>).
export type ScriptFieldType = "boolean" | "exec" | "integer" | "number" | "string" | "AerodynamicForceApplication" | "AerodynamicSurfaceRole" | "AmbienceEnvironment" | "AmbienceType" | "Audio" | "Axis" | "BotAI" | "BotAIType" | "Brick" | "BrickAsset" | "BrickCollision" | "BrickId" | "BrickMaterial" | "BrickOwner" | "BrickProperty" | "BrickType" | "ByteColor" | "CallableAbortReason" | "Character" | "ChatCommand" | "ChatCommandType" | "ClickDirection" | "Color" | "ColorSpace" | "Component" | "ComponentType" | "Content" | "DamageType" | "Developer" | "Direction" | "DisplayText" | "DisplayTextEasing" | "DisplayTextJustification" | "DragAxis" | "Drop" | "DropCause" | "DropRemoveReason" | "EasingDirection" | "EasingFunction" | "Entity" | "EntityId" | "EntityType" | "Environment" | "Explosion" | "ExplosionType" | "Font" | "Game" | "GameMode" | "GameRule" | "GameRuleType" | "Grid" | "GridBounds" | "GroundEnvironment" | "Item" | "ItemType" | "LightRayTracingVisibility" | "Music" | "Nav" | "NavEdgeType" | "NavMoveOptions" | "NavMoveStatus" | "NavPathStatus" | "NavQueryOptions" | "NebulaTexture" | "Object" | "OneShotAudio" | "Orientation" | "Particle" | "PawnCollisionChannel" | "PermissionState" | "PhysicsEntity" | "PhysicsFrictionMode" | "Pickup" | "PickupStacking" | "PickupType" | "Player" | "Prefab" | "Projectile" | "ProjectileSpawnLocation" | "ProjectileType" | "Quat" | "ReverbEffect" | "RigidJointInterpMode" | "Role" | "Rotator" | "RoundEndResult" | "SeatAirStrafeControl" | "SeatCameraOrigin" | "SeatFlightInvertOverride" | "SeatMode" | "SkyEnvironment" | "Sound" | "SpaceEnvironment" | "SpaceTexture" | "StarsTexture" | "StudioEnvironment" | "SweepCollisionChannel" | "Team" | "Terrain" | "TerrainEditorMode" | "TerrainPlateOffset" | "TerrainStepHeight" | "TerrainStyleField" | "TerrainWidth" | "TextFacing" | "TextMaterial" | "TextOutline" | "TextShading" | "TextTypeface" | "ThrusterForceApplication" | "TraceChannel" | "TraceTarget" | "Transform" | "Vector2" | "Vector2i" | "Vector3" | "Vector3i" | "Vector4" | "Vector4i" | "VehicleFlightHandling" | "VehicleMassDistribution" | "WaterEnvironment" | "Weapon" | "WeaponClass" | "WeaponInput" | "WeaponOuterState" | "WeaponResource" | "WeaponType" | "WheelEngineAudio" | "WireKind" | "WireValue" | AssetId<Struct>

--- Measurement unit for numeric and vector fields.
export type ScriptFieldUnit = "Micrometers" | "Millimeters" | "Centimeters" | "Meters" | "Kilometers" | "Plates" | "Studs" | "Bricks" | "Inches" | "Feet" | "Yards" | "Miles" | "Lightyears" | "Degrees" | "Radians" | "CentimetersPerSecond" | "MetersPerSecond" | "KilometersPerHour" | "MilesPerHour" | "DegreesPerSecond" | "RadiansPerSecond" | "CentimetersPerSecondSquared" | "MetersPerSecondSquared" | "Celsius" | "Farenheit" | "Kelvin" | "Micrograms" | "Milligrams" | "Grams" | "Kilograms" | "MetricTons" | "Ounces" | "Pounds" | "Stones" | "GramsPerCubicCentimeter" | "GramsPerCubicMeter" | "KilogramsPerCubicCentimeter" | "KilogramsPerCubicMeter" | "Newtons" | "PoundsForce" | "KilogramsForce" | "KilogramCentimetersPerSecondSquared" | "NewtonMeters" | "KilogramCentimetersSquaredPerSecondSquared" | "NewtonSeconds" | "KilogramCentimeters" | "KilogramMeters" | "Hertz" | "Kilohertz" | "Megahertz" | "Gigahertz" | "RevolutionsPerMinute" | "Bytes" | "Kilobytes" | "Megabytes" | "Gigabytes" | "Terabytes" | "Lumens" | "Candela" | "Lux" | "CandelaPerMeter2" | "ExposureValue" | "Nanoseconds" | "Microseconds" | "Milliseconds" | "Seconds" | "Minutes" | "Hours" | "Days" | "Months" | "Years" | "PixelsPerInch" | "Percentage" | "Multiplier" | "Pascals" | "KiloPascals" | "MegaPascals" | "GigaPascals" | "Unspecified"

--- Wire port role of a field on Content.Component.
export type ScriptFieldWireMode = "none" | "input" | "output"

--- Details-panel category heading options.
export type ScriptFieldCategorySpec = {
	--- Category identifier shared by grouped fields.
	name: string,
	--- Heading text in the details panel. Defaults to a formatted form of name.
	displayName: (string | Text)?,
	--- Starts this category expanded in the details panel.
	expandedByDefault: boolean?,
	--- Shows fields inline with no collapsible header. Defaults to false.
	inline: boolean?,
}

--- Declares a custom field on a content definition or Content.Struct, or overrides
--- attributes of an inherited field.
export type ScriptFieldSpec = {
	--- Field name. Must be a valid Luau identifier, unique case-insensitively, and
	--- not start with Dispatch_ on components.
	name: string,
	--- Field value type. Required for new fields. Optional when overriding an
	--- inherited field.
	type: ScriptFieldType?,
	--- Initial value for new instances. Disallowed on exec ports, runtime object
	--- references, and non-savable structs.
	default: any?,
	--- Saves this field in worlds and prefabs. Defaults to true. Always false for
	--- exec ports, runtime object references, and non-savable structs.
	saved: boolean?,
	--- Wire port role on Content.Component. Required for type = "exec". Defaults to
	--- "none".
	wire: ScriptFieldWireMode?,
	--- Hard lower bound on numeric and vector fields. Must be whole for integer and
	--- Vector3i.
	min: number?,
	--- Hard upper bound on numeric and vector fields. Must be >= min.
	max: number?,
	--- Lower bound of the details-panel slider.
	uiMin: number?,
	--- Upper bound of the details-panel slider. Must be >= uiMin.
	uiMax: number?,
	--- Step size when dragging or stepping in the details panel. Must be positive.
	uiStep: number?,
	--- Lower bound for players without unrestricted editing permission.
	restrictedMin: number?,
	--- Upper bound for players without unrestricted editing permission. Must be >=
	--- restrictedMin.
	restrictedMax: number?,
	--- Minimum decimal places shown in the details panel.
	minFractionalDigits: number?,
	--- Maximum decimal places shown in the details panel.
	maxFractionalDigits: number?,
	--- Minimum change before a numeric wire output propagates.
	graphOutputEpsilon: number?,
	--- Stored unit. Centimeters displays as studs. Defaults to "Unspecified".
	unit: ScriptFieldUnit?,
	--- Display unit in the details panel. Converts from unit.
	displayUnit: ScriptFieldUnit?,
	--- Label in the details panel and on wire ports. Defaults to a formatted form
	--- of name.
	displayName: (string | Text)?,
	--- Hover tooltip in the details panel.
	tooltip: (string | Text)?,
	--- Category name or heading table in the details panel.
	category: (string | ScriptFieldCategorySpec)?,
	--- Allows players to edit this field in the details panel. Always false for
	--- wire outputs. Defaults to true.
	editable: boolean?,
	--- Shows this field in the details panel. Defaults to true.
	visible: boolean?,
	--- Hides the reset-to-default button.
	disableResetToDefault: boolean?,
	--- Applies edits while dragging sliders or typing. Defaults to true.
	liveUpdate: boolean?,
	--- Starts a struct field expanded in the details panel. Defaults to false.
	expandedByDefault: boolean?,
	--- Keeps a struct field expanded in the details panel. Defaults to false.
	alwaysExpanded: boolean?,
	--- Hides the parent header row of a struct field. Defaults to false.
	hideStructRow: boolean?,
	--- Displays a boolean checkbox inverted. Defaults to false.
	showInverted: boolean?,
	--- Boolean field name controlling editability. Prefix with "!" to invert.
	editCondition: string?,
	--- Inverts editCondition. Defaults to false.
	invertEditCondition: boolean?,
	--- Boolean field name controlling visibility. Prefix with "!" to invert.
	visibleCondition: string?,
	--- Inverts visibleCondition. Defaults to false.
	invertVisibleCondition: boolean?,
	--- Details-panel presentation style ID, such as
	--- "Details.Presentation.ColorsetColor".
	presentation: string?,
	--- Uses a multi-line text box for string fields. Defaults to false.
	multiLine: boolean?,
	--- Maximum UTF-8 byte length for string fields (1 through 32768).
	maxBytes: number?,
	--- For WireValue fields, shows only the type selector. Defaults to false.
	typeSelectorOnly: boolean?,
	--- For WireValue fields, limits selectable types to arithmetic kinds. Defaults
	--- to false.
	arithmeticOnly: boolean?,
	--- For WireValue fields, alternative names hidden from the type picker (up to
	--- 32).
	disabledAlternatives: { string }?,
	--- For Component handle fields, restricts the picker to one component type by
	--- name or ID.
	acceptedComponentType: string?,
	--- For reference fields, allows clearing the value to nil. Defaults to true.
	canBeNull: boolean?,
	--- For reference fields, includes player objects in the picker. Defaults to
	--- false.
	offerPlayerObjects: boolean?,
}

--- An active AI behavior attached to a bot character. Provides movement, aiming,
--- and item input controls.
export type BotAI = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name shown in Bot AI pickers and catalogs.
	displayName: (string | Text)?,
	--- Short description shown in Bot AI pickers and catalogs.
	summary: (string | Text)?,
	--- Category this AI appears under in catalogs.
	category: (string | Text)?,
	--- Tab this AI appears under in catalogs.
	tab: (string | Text)?,
	--- Space-separated search aliases in catalogs.
	searchTags: (string | Text)?,
	--- Font Awesome icon name shown in Bot AI pickers and catalogs (e.g. "robot",
	--- "crosshairs").
	icon: string?,
	--- Hide this AI from catalogs and pickers.
	hideInCatalog: boolean?,
	--- Seconds between Think hook invocations for bots running this AI (clamped to
	--- >= 0.02s).
	thinkInterval: number?,
	--- Whether bots running this AI can be interacted with by clicking them.
	interactable: boolean?,
	--- Whether bots running this AI show a nearby interaction prompt in third
	--- person.
	nearbyInteractable: boolean?,
}

--- Script-defined brick asset built from any standard/procedural brick or an
--- auto-selected gate template.
export type BrickAsset = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Display name shown in the brick catalog. Defaults to the base brick or
	--- primary gate component's name.
	displayName: (string | Text)?,
	--- Category shown in the brick catalog. Defaults to the base brick or primary
	--- gate component's category.
	category: (string | Text)?,
	--- Tab shown in the brick catalog. Defaults to the base brick's tab or the wire
	--- tab for gate bricks.
	tab: (string | Text)?,
	--- Catalog summary for bricks without default components.
	summary: (string | Text)?,
	--- Brick-specific note appended after the primary default component's
	--- Description in the catalog.
	summaryNote: (string | Text)?,
	--- Space-separated search aliases in the catalog.
	searchTags: (string | Text)?,
	--- Exclude this brick from the placer menus while keeping it placeable and
	--- loadable.
	hideFromCatalog: boolean?,
	--- Prevent placing this brick in any grid and exclude it from catalogs (for
	--- template bricks).
	unplaceable: boolean?,
	--- Reject this brick when loading a world or prefab.
	unloadable: boolean?,
	--- File this brick under advanced tabs in the spawn menu.
	advanced: boolean?,
	--- Seeds the gamemode's Admin Gates limit setting.
	isAdminGate: boolean?,
	--- Build an auto-selected gate brick from the first component's wire ports.
	gate: boolean?,
	--- Optional gate template body variant suffix (e.g. "Microchip" or "Round")
	--- when gate = true.
	gateVariant: string?,
	--- When true on a gate brick with more than 4 ports on a side, generates a
	--- resizable gate brick.
	resizableGate: boolean?,
	--- Default half-size when spawning a procedural brick.
	defaultEditorSize: Vector3i?,
	--- Size presets for a procedural brick in the catalog.
	brickMenuSizePresets: { Vector3i }?,
	--- When true on a brick copied from a native brick, keeps its default
	--- components before adding `components`.
	inheritBaseComponents: boolean?,
	--- Disables the brick's omniport.
	disableOmniport: boolean?,
	--- Local-space position of the brick's omniport.
	omniportPosition: Vector3?,
	--- Default component types attached when this brick is placed (script content
	--- IDs or native names like "PointLight").
	components: { string }?,
	--- Optional explicit physical wire port overrides.
	wirePorts: { ScriptBrickWirePort }?,
	--- Decal icon asset rendered on the brick's face (e.g.
	--- `base:brick_icons/bolt`).
	icon: AssetId<Texture2D>?,
	--- Uses the brick's bottom as a virtual stud for upward orientation.
	forceBottomStudPivot: boolean?,
	--- Extra rotation for the brick's catalog thumbnail preview.
	addedPreviewRotation: Rotator?,
	--- Render this brick's thumbnail from directly above.
	topDownPreview: boolean?,
	--- Hide the grid plane in this brick's thumbnail.
	hidePreviewGrid: boolean?,
}

--- A custom slash command defined by a content package.
export type ChatCommand = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Slash command name players type without the leading '/' (case-insensitive).
	name: string?,
	--- Description shown in /help and /help <command>.
	description: (string | Text)?,
	--- When true, accepts any arguments without count or type matching; rawArgs
	--- holds the full trimmed string and args is empty.
	rawArgs: boolean?,
	--- Alternate command names (without leading '/') that invoke this command
	--- without adding extra entries to /help.
	aliases: { string }?,
	--- Permission tag names required to run this command (e.g. "BR.Permission.TP").
	--- Empty allows anyone.
	permissions: { Permission }?,
}

--- A script-defined brick component. Access custom fields directly on the instance.
--- Exec inputs read as booleans during Execute, and assigning true to an exec
--- output pulses it.
export type Component = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Category for the component in UI.
	category: (string | Text)?,
	--- What this component is called in UI.
	displayName: (string | Text)?,
	--- Description for the component in UI and generated gate tooltip.
	summary: (string | Text)?,
	--- Localized space-separated aliases copied to generated gate catalog search.
	searchTags: (string | Text)?,
	--- Icon name in UI, such as "Component_Gate" or a Font Awesome glyph name.
	icon: string?,
	--- Whether the component should be shown in UI at all - and whether the server
	--- accepts user attempts to attach it.
	playerSpawnable: boolean?,
	--- Saved data version of this component type; raise when changing saved fields
	--- so Migrate hooks can upgrade older saves.
	version: number?,
	--- Whether to use the interact press animation.
	useInteractPressAnimation: boolean?,
	--- Enable interact prompt and press/release events on bricks carrying this
	--- component.
	interactable: boolean?,
	--- Receive character begin/end touch events on bricks carrying this component.
	receiveTouch: boolean?,
	--- Receive brick damage events on bricks carrying this component.
	receiveDamage: boolean?,
	--- Mark a vertex component without exec inputs as pure (read-only during wire
	--- execution).
	pure: boolean?,
}

--- Describes a form of damage, its kill-feed icon, and its physical impulse.
export type DamageType = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Kill-feed icon texture.
	icon: AssetId<Texture2D>?,
	--- Size of the kill-feed icon in DPI-scaled screen pixels.
	iconSize: Vector2?,
	--- Tint applied to the kill-feed icon.
	iconTint: Color?,
	--- Whether this damage type is used for headshots.
	causedByHeadshot: boolean?,
	--- Whether this damage type is used for explosions.
	causedByExplosion: boolean?,
	--- Whether this damage is caused by physics (falling into the ground, being
	--- crushed, etc.).
	causedByPhysics: boolean?,
	--- Whether this damage is powerful enough to dismantle the victim.
	dismantleCharacter: boolean?,
	--- Whether this damage avoids halting health regeneration.
	doNotStopHealthRegen: boolean?,
	--- Multiplier for self-inflicted damage from this damage type.
	selfDamageScale: number?,
	--- Whether this damage is caused by the world (falling out of bounds,
	--- environmental hazards, etc.).
	causedByWorld: boolean?,
	--- Whether damage events still fire when the damage amount is zero.
	allowZeroDamage: boolean?,
	--- Whether imparted momentum scales with the target's mass.
	scaleMomentumByMass: boolean?,
	--- Magnitude of the physical impulse applied to damaged characters and physics
	--- entities.
	damageImpulse: number?,
	--- Maximum velocity change from radial damage impulses. Zero disables the
	--- limit.
	maxRadialDamageDeltaVelocity: number?,
	--- Magnitude of the impulse applied to destructible meshes.
	destructibleImpulse: number?,
}

--- An emote picked from the emote wheel.
export type Emote = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Montage the character plays; the emote ends with it.
	animMontage: AssetId<AnimMontage>?,
	--- Icon on the emote wheel.
	icon: AssetId<Texture2D>?,
	--- Name on the emote wheel.
	displayText: (string | Text)?,
	--- Camera offset in centimeters while the emote plays.
	cameraOffset: Vector3?,
	--- Cancelled after every other active emote.
	isPriorityEmote: boolean?,
	--- Stops when the character moves.
	cancelByMovement: boolean?,
	--- Only plays on the third-person body.
	onlyThirdPerson: boolean?,
	--- Can start while the character holds an item.
	canUseWithItems: boolean?,
	--- Left off the emote wheel.
	hideInList: boolean?,
}

--- Describes an explosion: its particle and sound effects, radial damage, and
--- optional spawned projectiles.
export type Explosion = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Particle effect to spawn for this explosion.
	particleEffect: AssetId<ParticleSystem>?,
	--- Sound effect to spawn for this explosion.
	soundEffect: AssetId<SoundBase>?,
	--- Whether radial damage is enabled for this explosion.
	enableRadialDamage: boolean?,
	--- Whether walls occlude the radial damage. Currently not functional.
	enableRadialDamageOcclusion: boolean?,
	--- DamageType asset applied to targets caught in the explosion.
	radialDamageType: AssetId<DamageType>?,
	--- Scales the radius within which this explosion carves bricks, relative to its
	--- damage radius. 0 never carves.
	brickDestructionRadiusScale: number?,
	--- Fraction of the outer brick-carve radius frayed deterministically for jagged
	--- crater edges. 0 is a crisp geometric shape.
	brickDestructionFray: number?,
	--- Scale multipliers along the explosion's local (Forward, Right, Up) axes for
	--- shaped brick carving.
	brickDestructionShapeScale: Vector3?,
	--- Roll angle in degrees around the explosion's forward axis when orienting a
	--- shaped brick carve.
	brickDestructionRollDegrees: number?,
	--- Base damage, inner/outer radii, and falloff curve for the explosion.
	radialDamageParams: RadialDamageParams?,
	--- Projectile to spawn with the explosion.
	projectile: AssetId<Projectile>?,
	--- How many shots to spawn during the explosion.
	numberOfShots: number?,
	--- Cone angle for random spread, in degrees.
	spreadConeAngle: number?,
	--- Whether random spread is biased towards the center.
	spreadBiasedTowardsCenter: boolean?,
}

--- A script-defined gamemode-wide rule composable in Edit Game and Luau.
export type GameRule = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name shown in the Edit Game rule catalog.
	displayName: (string | Text)?,
	--- Short description shown in the Edit Game rule catalog.
	summary: (string | Text)?,
	--- Category this rule appears under in the Edit Game rule catalog.
	category: (string | Text)?,
	--- Tab this rule appears under in the Edit Game rule catalog.
	tab: (string | Text)?,
	--- Space-separated search aliases in the rule catalog.
	searchTags: (string | Text)?,
	--- Font Awesome icon name shown in the rule catalog (e.g. "star", "skull").
	icon: string?,
	--- Hide this rule from the Edit Game rule catalog.
	hideInCatalog: boolean?,
	--- Allow adding more than one instance of this rule to the same container.
	multiAddable: boolean?,
}

--- A pickup that gives whoever takes it an item, such as a weapon.
export type ItemPickup = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- The item class that this pickup should display and give to characters when
	--- picked up.
	item: AssetId<Weapon>?,
	--- Whether this can be picked up multiple times.
	allowMultiPickup: boolean?,
	--- The pickup's static mesh.
	staticMesh: AssetId<StaticMesh>?,
	--- Replaces the mesh's materials, slot by slot, where a thumbnail shows it. A
	--- placed pickup takes its materials from the collections.
	meshMaterials: { AssetId<MaterialInterface> }?,
	--- Colors passed to the mesh's material (up to 16 entries). Holds at most 16
	--- entries.
	meshColors: { ByteColor }?,
	--- If set, will override the default material collections specified in the game
	--- state.
	materials: { PickupMaterialCollection }?,
}

--- A script-driven pickup whose behavior is implemented by Pickup.Touch handlers.
export type Pickup = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name shown in the catalog.
	displayName: (string | Text)?,
	--- Category this pickup appears under in the catalog.
	category: (string | Text)?,
	--- Tab this pickup appears under in the catalog.
	tab: (string | Text)?,
	--- Short description shown in the catalog.
	summary: (string | Text)?,
	--- Hide this pickup from the catalog.
	hideInCatalog: boolean?,
	--- The pickup's static mesh.
	staticMesh: AssetId<StaticMesh>?,
	--- Replaces the mesh's materials, slot by slot, where a thumbnail shows it. A
	--- placed pickup takes its materials from the collections.
	meshMaterials: { AssetId<MaterialInterface> }?,
	--- Colors passed to the mesh's material (up to 16 entries). Holds at most 16
	--- entries.
	meshColors: { ByteColor }?,
	--- If set, will override the default material collections specified in the game
	--- state.
	materials: { PickupMaterialCollection }?,
}

--- A prefab defined by a content package via Content.Prefab.Define, referencing a
--- .brz file under assets/.
export type Prefab = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Package-relative .brz file under assets/ (normalized to
	--- "<package>:assets/..." by the define stage).
	file: string?,
	--- Localized display name shown in the spawn menu, prefab picker, and Luau
	--- prefab.name.
	displayName: (string | Text)?,
	--- Spawn menu tab display name (an existing tab or a new one).
	tab: (string | Text)?,
	--- Spawn menu section (category) display name within `tab`.
	section: (string | Text)?,
	--- Exclude this prefab from the spawn menu while keeping it usable in scripts,
	--- foliage, and pickers.
	hideFromSpawnMenu: boolean?,
}

--- A projectile fired by a weapon or a projectile spawner.
export type Projectile = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name of the projectile to show in UI.
	displayName: (string | Text)?,
	--- Category of the projectile to show in UI.
	category: (string | Text)?,
	--- Tab of the projectile to show in UI.
	tab: (string | Text)?,
	--- Description of the projectile to show in tooltips.
	summary: (string | Text)?,
	--- Whether to hide the projectile in UI.
	hideInCatalog: boolean?,
	--- Speed it starts with, in centimeters per second.
	speed: number?,
	--- Speed it never exceeds; zero for no limit.
	maxSpeed: number?,
	--- How much of the world's gravity pulls on it.
	gravityScale: number?,
	--- Whether the projectile bounces off surfaces instead of stopping on impact.
	bounces: boolean?,
	--- Share of its speed it keeps along the normal of what it bounces off.
	bounciness: number?,
	--- How much a bounce slows it along the surface.
	friction: number?,
	--- A bounce that leaves it slower than this stops it.
	bounceStopSpeed: number?,
	--- How fast its mesh spins, in degrees per second.
	spinSpeed: Rotator?,
	--- Scales its spin at every bounce.
	spinSpeedBounceMultiplier: number?,
	--- It turns to face where it flies.
	rotationFollowsVelocity: boolean?,
	--- Forces simulation in multiple sub-steps per frame for more accurate
	--- fast-projectile movement.
	forceSubStepping: boolean?,
	--- It steers towards its target.
	homing: boolean?,
	--- How hard it steers towards its target.
	homingAcceleration: number?,
	--- Gain of its proportional navigation towards its target.
	homingNavigationGain: number?,
	--- Seconds after spawn before forward motor thrust engages.
	motorDelay: number?,
	--- Forward acceleration along velocity in cm/s^2 once the motor engages, capped
	--- by `maxSpeed`.
	motorAcceleration: number?,
	--- Radius of the sphere it collides as.
	collisionRadius: number?,
	--- The projectile does not hit characters.
	passThroughCharacters: boolean?,
	--- Seconds until it is removed; zero for never.
	lifetime: number?,
	--- How projectiles are spawned and replicated to other players.
	replicationMode: WeaponProjectileReplicationMode?,
	--- Explosion to spawn on bounce.
	bounceExplosion: AssetId<Explosion>?,
	--- Explosion to spawn on final impact.
	impactExplosion: AssetId<Explosion>?,
	--- Explosion to spawn on impacting a damageable object such as a player. If
	--- unset, will spawn impact explosion instead.
	directHitExplosion: AssetId<Explosion>?,
	--- Explosion to spawn on achieving a headshot on a player. If unset, will spawn
	--- impact explosion instead.
	headshotExplosion: AssetId<Explosion>?,
	--- Explosion to spawn when life span runs out.
	timeoutExplosion: AssetId<Explosion>?,
	--- The damage type to use for direct hits.
	directDamageType: AssetId<DamageType>?,
	--- How much damage to deal to direct hits.
	directDamage: number?,
	--- The damage type to use for headshots. Leave empty to disable headshots.
	headshotDamageType: AssetId<DamageType>?,
	--- How much damage to deal to headshots. Unused if `headshotDamageType` is
	--- `nil`.
	headshotDamage: number?,
	--- Explodes on contact with a damageable target (such as a character or brick)
	--- instead of bouncing.
	explodeOnDirectHit: boolean?,
	--- Explodes when it begins to slide along a surface.
	explodeOnSlide: boolean?,
	--- If true, excludes directly hit targets from radial damage caused by
	--- explosions.
	excludeDirectHitsFromExplosions: boolean?,
	--- Whether direct hits from this projectile show client hitmarkers.
	showHitmarker: boolean?,
	--- Optionally specify a curve to scale the direct damage over distance.
	directDamageScaleCurve: RuntimeFloatCurve?,
	--- Static mesh displayed for this projectile.
	staticMesh: AssetId<StaticMesh>?,
	--- Offset of the projectile's mesh relative to its collision sphere, in cm.
	meshLocation: Vector3?,
	--- Rotation of the projectile's mesh relative to its collision sphere, in
	--- degrees.
	meshRotation: Rotator?,
	--- Scale of the projectile's mesh.
	meshScale: Vector3?,
	--- Whether the mesh is drawn.
	meshVisible: boolean?,
	--- Whether the mesh casts a shadow.
	meshCastsShadow: boolean?,
	--- Replace the mesh's materials, slot by slot.
	meshMaterials: { AssetId<MaterialInterface> }?,
	--- Colors for the projectile's mesh. Holds at most 16 entries.
	meshColors: { ByteColor }?,
	--- Particle effect that follows it.
	trailParticles: AssetId<ParticleSystem>?,
	--- Offset of the trail particle effect relative to the projectile, in cm.
	trailLocation: Vector3?,
	--- Rotation of the trail particle effect relative to the projectile, in
	--- degrees.
	trailRotation: Rotator?,
	--- Scale of the trail particle effect.
	trailScale: Vector3?,
	--- Plays when the projectile bounces at `bounceSoundMinSpeed` or faster.
	bounceSound: AssetId<SoundBase>?,
	--- Volume multiplier for `bounceSound` (default 1).
	bounceSoundVolume: number?,
	--- Pitch multiplier for `bounceSound` (default 1).
	bounceSoundPitch: number?,
	--- Minimum speed in cm/s required for a bounce to play `bounceSound`.
	bounceSoundMinSpeed: number?,
	--- Sounds that play at the projectile while it exists.
	attachedSounds: { WeaponAttachedSound }?,
	--- Lights on the projectile's mesh.
	attachedLights: { WeaponAttachedLight }?,
}

--- A pickup that gives whoever takes it weapon resources, such as ammunition.
export type ResourcePickup = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Display name for this pickup.
	displayName: (string | Text)?,
	--- Weapon resources for this pickup.
	resources: { WeaponResourcePickup }?,
	--- The pickup's static mesh.
	staticMesh: AssetId<StaticMesh>?,
	--- Replaces the mesh's materials, slot by slot, where a thumbnail shows it. A
	--- placed pickup takes its materials from the collections.
	meshMaterials: { AssetId<MaterialInterface> }?,
	--- Colors passed to the mesh's material (up to 16 entries). Holds at most 16
	--- entries.
	meshColors: { ByteColor }?,
	--- If set, will override the default material collections specified in the game
	--- state.
	materials: { PickupMaterialCollection }?,
}

--- A script-defined struct grouping fields usable as a field type on content
--- definitions.
export type Struct = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name shown in the details panel when this struct is displayed.
	displayName: (string | Text)?,
}

--- A script-defined rule composable on the game mode, a team, or a character.
export type TeamRule = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Name shown in the Edit Game rule catalog.
	displayName: (string | Text)?,
	--- Short description shown in the Edit Game rule catalog.
	summary: (string | Text)?,
	--- Category this rule appears under in the Edit Game rule catalog.
	category: (string | Text)?,
	--- Tab this rule appears under in the Edit Game rule catalog.
	tab: (string | Text)?,
	--- Space-separated search aliases in the rule catalog.
	searchTags: (string | Text)?,
	--- Font Awesome icon name shown in the rule catalog (e.g. "star", "skull").
	icon: string?,
	--- Hide this rule from the Edit Game rule catalog.
	hideInCatalog: boolean?,
	--- Allow adding more than one instance of this rule to the same container.
	multiAddable: boolean?,
	--- Restrict this rule to per-team containers only (hide from gamemode-wide
	--- rules).
	teamOnly: boolean?,
	--- Allow adding this rule directly to individual characters.
	characterAddable: boolean?,
}

--- A terrain biome script defined by a content package via
--- Content.TerrainBiome.Define, referencing a .luau file under assets/.
export type TerrainBiome = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Package-relative .luau biome script under assets/ (normalized to
	--- "<package>:assets/..." by the define stage).
	file: string?,
	--- Localized display name shown in the terrain biome picker.
	displayName: (string | Text)?,
	--- Short description shown in the terrain biome picker.
	description: (string | Text)?,
}

--- A root terrain worldgen script defined by a content package via
--- Content.TerrainWorldScript.Define, referencing a .luau file under assets/.
export type TerrainWorldScript = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Package-relative .luau root worldgen script under assets/ (normalized to
	--- "<package>:assets/..." by the define stage).
	file: string?,
	--- Localized display name of this world script.
	displayName: (string | Text)?,
	--- Short description of this world script.
	description: (string | Text)?,
}

--- A complete terrain worldgen set (one root world script plus one or more biomes)
--- defined via Content.TerrainWorldgenSet.Define.
export type TerrainWorldgenSet = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Root worldgen script placed at "world" in the terrain script set.
	worldScript: AssetId<TerrainWorldScript>?,
	--- Biomes included in this worldgen set, each placed at "biomes/<stem>".
	biomes: { AssetId<TerrainBiome> }?,
	--- Localized display name shown in the "Set From Mod..." picker.
	displayName: (string | Text)?,
	--- Short description shown in the "Set From Mod..." picker.
	description: (string | Text)?,
}

--- A weapon held by a character.
export type Weapon = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Weapon name shown in UI. Per-instance name overrides are network-synced to
	--- all players.
	displayName: (string | Text)?,
	--- Category of the weapon to show in UI.
	category: (string | Text)?,
	--- Tab of the weapon to show in UI.
	tab: (string | Text)?,
	--- Description of the weapon to show in tooltips.
	summary: (string | Text)?,
	--- Whether to hide the weapon in UI.
	hideInCatalog: boolean?,
	--- Controls what kill icon should be displayed on the HUD, next to the ammo
	--- counter.
	hudIcon: AssetId<Texture2D>?,
	--- Controls how the weapon should be rotated when generating kill icons.
	killIconRotation: Rotator?,
	--- The state machine description controls how weapons of this type will behave.
	stateMachine: AssetId<WeaponStateMachine>?,
	--- Default projectile fired by FireProjectile behaviors unless overridden.
	defaultProjectile: AssetId<Projectile>?,
	--- Secondary projectile fired by FireProjectile behaviors with
	--- useSecondaryProjectile set.
	secondaryProjectile: AssetId<Projectile>?,
	--- Default explosion spawned by FireHitscan behaviors unless overridden.
	defaultExplosion: AssetId<Explosion>?,
	--- Secondary explosion spawned by FireHitscan behaviors with
	--- useSecondaryExplosion set.
	secondaryExplosion: AssetId<Explosion>?,
	--- Meant for bot usage, disables resource handling to give infinite ammo
	infiniteAmmo: boolean?,
	--- Whether hits from this weapon show client hitmarkers.
	showHitmarker: boolean?,
	--- Base scale applied to projectiles fired by this weapon on top of wielder
	--- scale.
	defaultProjectileScale: number?,
	--- Tests every frame whether the weapon's muzzle is blocked and shows a yellow
	--- secondary crosshair at the block point.
	checkForMuzzleBlock: boolean?,
	--- if set to true, enables face-firing where the projectile is launched from
	--- the face in first-person and the mesh is interpolated from the muzzle
	allowFaceFiring: boolean?,
	--- Ammo counters to show.
	ammoCounters: { WeaponAmmoCounter }?,
	--- Configuration for how bots wield and fire this weapon.
	botSettings: WeaponBotConfig?,
	--- Boxes the state machine's melee states sweep to find hits.
	meleeColliders: { WeaponMeleeCollider }?,
	--- How many of this item one inventory slot holds, unless a gamemode's Custom
	--- Stack Limits rule names it.
	maxStackSize: number?,
	--- Whether the character interact action still works while this item is wielded
	--- (e.g. the connector's interact passthrough).
	allowInteractWhileWielded: boolean?,
	--- Whether this item can be aimed.
	canAim: boolean?,
	--- The item's mesh.
	skeletalMesh: AssetId<SkeletalMesh>?,
	--- Animation class driving the weapon mesh.
	animClass: AssetId<AnimInstance>?,
	--- Replaces the mesh's own physics asset when set.
	physicsAsset: AssetId<PhysicsAsset>?,
	--- Socket to attach the item to.
	attachSocket: string?,
	--- Aim Offset used on the player. Empty uses the default item holding
	--- animation.
	aimOffset: AssetId<AimOffsetBlendSpace>?,
	--- Idle pose for this item
	idleSequence: AssetId<AnimSequence>?,
	--- How much the models of the player's hands and weapon will be offset in the
	--- first person view.
	viewOffset: Vector3?,
	--- A sound to play walking with this weapon.
	equippedFootstepLayer: AssetId<SoundBase>?,
	--- Colors passed to the mesh's material (up to 16 entries). Holds at most 16
	--- entries.
	meshColors: { ByteColor }?,
	--- Lights on the weapon's mesh.
	attachedLights: { WeaponAttachedLight }?,
	--- Particle effects on the weapon's mesh.
	attachedParticles: { WeaponAttachedParticles }?,
}

--- A named ammo or charge pool held by weapons and optionally by players in their
--- reserve.
export type WeaponResource = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- Display name for this resource.
	displayName: (string | Text)?,
	--- Whether this resource is hidden from player-facing resource selectors.
	hidden: boolean?,
	--- The icon shown for the resource: next to the HUD's ammo counter and in the
	--- inventory's resource list.
	hudIcon: AssetId<Texture2D>?,
	--- Whether players have a reserve pool of this resource.
	playerHas: boolean?,
	--- Min value for how much of the resource a player can have at once.
	playerMin: number?,
	--- Max value for how much of the resource a player can have at once.
	playerMax: number?,
	--- The amount of this resource a player starts with.
	playerStarting: number?,
	--- Sound to play on pickup.
	playerPickupSound: AssetId<SoundBase>?,
	--- Overrides how weapons draw from this resource's player or weapon pools.
	resourceUsageOverride: WeaponResourceUsageOverride?,
}

--- The states a weapon can be in and the transitions between them. Every weapon
--- that names it shares it.
export type WeaponStateMachine = {
	--- Hides this definition from catalogs and spawners. Derived and copied
	--- definitions start concrete unless they also set abstract.
	abstract: boolean?,
	--- Custom fields for instances of this definition, in details-panel and
	--- wire-port order.
	fields: { ScriptFieldSpec }?,
	--- How long it takes to equip the weapon, in seconds.
	equipDuration: number?,
	--- A sound to play when equipping this weapon.
	equipSound: AssetId<SoundBase>?,
	--- An animation montage to play on the weapon mesh when equipping this weapon.
	weaponEquipAnimation: AssetId<AnimMontage>?,
	--- An animation montage to play on the player mesh when equipping this weapon.
	playerEquipAnimation: AssetId<AnimMontage>?,
	--- A sound to play walking with this weapon.
	equippedFootstepLayer: AssetId<SoundBase>?,
	--- How long it takes to unequip the weapon, in seconds.
	unequipDuration: number?,
	--- A sound to play when unequipping this weapon.
	unequipSound: AssetId<SoundBase>?,
	--- An animation montage to play on the weapon mesh when unequipping this
	--- weapon.
	weaponUnequipAnimation: AssetId<AnimMontage>?,
	--- An animation montage to play on the player mesh when unequipping this
	--- weapon.
	playerUnequipAnimation: AssetId<AnimMontage>?,
	--- The resources that the state machine's behaviours change and its transitions
	--- test. Holds at most 8 entries.
	resources: { WeaponResourceSlot }?,
	--- The list of states this weapon can be in.
	states: { WeaponState }?,
}

--- Namespaces for defining and looking up custom content (such as `Content.Weapon`
--- and `Content.Component`).
declare Content: {
	--- An active AI behavior attached to a bot character. Provides movement,
	--- aiming, and item input controls.
	BotAI: ContentType<BotAI>,
	--- Script-defined brick asset built from any standard/procedural brick or an
	--- auto-selected gate template.
	BrickAsset: ContentType<BrickAsset>,
	--- A custom slash command defined by a content package.
	ChatCommand: ContentType<ChatCommand>,
	--- A script-defined brick component. Access custom fields directly on the
	--- instance. Exec inputs read as booleans during Execute, and assigning true to
	--- an exec output pulses it.
	Component: ContentType<Component>,
	--- Describes a form of damage, its kill-feed icon, and its physical impulse.
	DamageType: ContentType<DamageType>,
	--- An emote picked from the emote wheel.
	Emote: ContentType<Emote>,
	--- Describes an explosion: its particle and sound effects, radial damage, and
	--- optional spawned projectiles.
	Explosion: ContentType<Explosion>,
	--- A script-defined gamemode-wide rule composable in Edit Game and Luau.
	GameRule: ContentType<GameRule>,
	--- A pickup that gives whoever takes it an item, such as a weapon.
	ItemPickup: ContentType<ItemPickup>,
	--- A script-driven pickup whose behavior is implemented by Pickup.Touch
	--- handlers.
	Pickup: ContentType<Pickup>,
	--- A prefab defined by a content package via Content.Prefab.Define, referencing
	--- a .brz file under assets/.
	Prefab: ContentType<Prefab>,
	--- A projectile fired by a weapon or a projectile spawner.
	Projectile: ContentType<Projectile>,
	--- A pickup that gives whoever takes it weapon resources, such as ammunition.
	ResourcePickup: ContentType<ResourcePickup>,
	--- A script-defined struct grouping fields usable as a field type on content
	--- definitions.
	Struct: ContentType<Struct>,
	--- A script-defined rule composable on the game mode, a team, or a character.
	TeamRule: ContentType<TeamRule>,
	--- A terrain biome script defined by a content package via
	--- Content.TerrainBiome.Define, referencing a .luau file under assets/.
	TerrainBiome: ContentType<TerrainBiome>,
	--- A root terrain worldgen script defined by a content package via
	--- Content.TerrainWorldScript.Define, referencing a .luau file under assets/.
	TerrainWorldScript: ContentType<TerrainWorldScript>,
	--- A complete terrain worldgen set (one root world script plus one or more
	--- biomes) defined via Content.TerrainWorldgenSet.Define.
	TerrainWorldgenSet: ContentType<TerrainWorldgenSet>,
	--- A weapon held by a character.
	Weapon: ContentType<Weapon>,
	--- A named ammo or charge pool held by weapons and optionally by players in
	--- their reserve.
	WeaponResource: ContentType<WeaponResource>,
	--- The states a weapon can be in and the transitions between them. Every weapon
	--- that names it shares it.
	WeaponStateMachine: ContentType<WeaponStateMachine>,
}
