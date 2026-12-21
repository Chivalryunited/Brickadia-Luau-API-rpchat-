-- Brickadia Terrain Script Luau API

--- 2D vector of coordinates in world centimeters.
declare extern type TerrainVec2 with
	read x: number
	read y: number

	function __add(self, other: TerrainVec2): TerrainVec2
	function __sub(self, other: TerrainVec2): TerrainVec2
	function __unm(self): TerrainVec2
	function __mul(self, other: TerrainVec2 | number): TerrainVec2
	function __div(self, other: TerrainVec2 | number): TerrainVec2
	function dot(self, other: TerrainVec2): number
end

--- 3D vector of coordinates in world centimeters.
declare extern type TerrainVec3 with
	read x: number
	read y: number
	read z: number
	read xy: TerrainVec2

	function __add(self, other: TerrainVec3): TerrainVec3
	function __sub(self, other: TerrainVec3): TerrainVec3
	function __unm(self): TerrainVec3
	function __mul(self, other: TerrainVec3 | number): TerrainVec3
	function dot(self, other: TerrainVec3): number
end

--- Sample returned by a 2D Voronoi cell field.
export type TerrainCellSample = {
	--- Distance to the nearest cell center, in cell units.
	read nearest: number,
	--- Distance to the nearest cell border, in cell units.
	read edge: number,
	--- Vector from the nearest cell center to the sample point.
	read offset: TerrainVec2,
	--- Hashed identifier of the nearest cell.
	read id: number,
	--- Deterministic float in `[0, 1)` for this cell and stream `index`.
	read unit: (self: TerrainCellSample, index: number) -> number,
	--- Extracts bit range `(id >> shift) & mask` from the cell ID as a number.
	read bits: (self: TerrainCellSample, shift: number, mask: number) -> number,
	--- Returns `(id >> (shift or 0)) % divisor` from the cell ID as a number.
	read mod: (self: TerrainCellSample, divisor: number, shift: number?) -> number,
}

--- Sample returned by a 2D square grid field.
export type TerrainGridSample = {
	--- X offset inside the cell in `[0, cellSize)`.
	read inX: number,
	--- Y offset inside the cell in `[0, cellSize)`.
	read inY: number,
	--- Cell center in world coordinates.
	read center: (self: TerrainGridSample) -> TerrainVec2,
	--- Deterministic float in `[0, 1)` for this cell, `index` and `salt`.
	read hash: (self: TerrainGridSample, index: number, salt: number) -> number,
	--- Extracts bit range `(hash >> shift) & mask` from the cell hash as a number.
	read bits: (self: TerrainGridSample, shift: number, mask: number) -> number,
	--- Deterministic float in `[0, 1)` at grid coordinates `(x, y)` with optional `xor`.
	read hashAt: (self: TerrainGridSample, x: number, y: number, xor: number?) -> number,
}

--- Sample returned by a directional gully field.
export type TerrainGullySample = {
	--- Wave value in `[-1, 1]` across the slope.
	read wave: number,
	--- Analytical slope derivative along X.
	read slopeX: number,
	--- Analytical slope derivative along Y.
	read slopeY: number,
}

--- Sample returned by `cubes:find`.
export type TerrainCubeSample = {
	--- Stepped column height in `[0, 1]`.
	read tall: number,
	--- Hashed identifier of the sampled column.
	read id: number,
}

--- Sample returned by a 3D spheres field.
export type TerrainSphereSample = {
	--- Signed distance to the nearest sphere (negative inside).
	read distance: number,
	--- Radius of the nearest sphere.
	read radius: number,
	--- Hashed identifier of the nearest sphere.
	read id: number,
	--- Deterministic float in `[0, 1)` for this sphere and stream `index`.
	read unit: (self: TerrainSphereSample, index: number) -> number,
	--- Extracts bit range `(id >> shift) & mask` from the sphere ID as a number.
	read bits: (self: TerrainSphereSample, shift: number, mask: number) -> number,
	--- Returns `(id >> (shift or 0)) % divisor` from the sphere ID as a number.
	read mod: (self: TerrainSphereSample, divisor: number, shift: number?) -> number,
}

--- Sample returned by `spheres:floor`.
export type TerrainSphereFloorSample = {
	--- Depth below the nearest sphere's underside (0 outside).
	read depth: number,
	--- Distance from the nearest sphere footprint edge (negative inside).
	read edge: number,
	--- Normalized distance from the sphere center (`1` at footprint edge).
	read out: number,
	--- Footprint radius of the nearest sphere (0 when none is in range).
	read radius: number,
	--- Hashed identifier of the nearest sphere.
	read id: number,
	--- Deterministic float in `[0, 1)` for this sphere and stream `index`.
	read unit: (self: TerrainSphereFloorSample, index: number) -> number,
	--- Extracts bit range `(id >> shift) & mask` from the sphere ID as a number.
	read bits: (self: TerrainSphereFloorSample, shift: number, mask: number) -> number,
	--- Returns `(id >> (shift or 0)) % divisor` from the sphere ID as a number.
	read mod: (self: TerrainSphereFloorSample, divisor: number, shift: number?) -> number,
}

--- Zero-based biome index returned by `Terrain.biome`.
export type BiomeId = number

--- Biome candidate returned by `regions:at` or `Terrain.override`.
export type TerrainLayoutCandidate = {
	--- Zero-based biome index from `Terrain.biome`.
	biome: BiomeId,
	--- Blend weight at the sample point.
	weight: number,
	--- Region center position.
	region: TerrainVec2,
}

--- Biome candidate accepted in a world layout's return list.
export type TerrainLayoutOutput = {
	--- Zero-based biome index from `Terrain.biome`.
	read biome: BiomeId,
	--- Blend weight at the sample point.
	read weight: number,
	--- Region center position.
	read region: TerrainVec2,
}

--- 2D gradient noise or fbm field.
declare extern type TerrainNoiseField with
	--- Samples 2D gradient noise or fbm at `pos` in `[-1, 1]`.
	function at(self, pos: TerrainVec2): number
end

--- 3D gradient noise field.
declare extern type TerrainNoise3Field with
	--- Samples 3D gradient noise at `pos` in `[-1, 1]`.
	function at(self, pos: TerrainVec3): number
end

--- 2D Voronoi cell field.
declare extern type TerrainCellField with
	--- Samples the nearest 2D Voronoi cell at `pos`.
	function at(self, pos: TerrainVec2): TerrainCellSample
end

--- 2D square grid field.
declare extern type TerrainGridField with
	--- Samples the 2D square grid cell containing `pos`.
	function at(self, pos: TerrainVec2): TerrainGridSample
end

--- Directional gully field aligned across a terrain slope.
declare extern type TerrainGullyField with
	--- Samples the gully wave and slope derivatives along unit across-slope vector `(acrossX, acrossY)`.
	function at(self, pos: TerrainVec2, acrossX: number, acrossY: number): TerrainGullySample
end

--- Rotated stepped-column field for blocky or crystalline formations.
declare extern type TerrainCubesField with
	--- Column height at `pos` with occupancy `share`.
	function at(self, pos: TerrainVec2, share: number): number
	--- Column height and cell identifier at `pos` with occupancy `share`.
	function find(self, pos: TerrainVec2, share: number): TerrainCubeSample
end

--- 2D stepped terrace levels field.
declare extern type TerrainLevelsField with
	--- Samples the smoothly blended terrace level at `pos` in `[0, levels - 1]`.
	function at(self, pos: TerrainVec2): number
end

--- 3D scattered-spheres field for craters, boulders, arches or floating islands.
declare extern type TerrainSpheresField with
	--- Samples the nearest 3D sphere at `pos`.
	function at(self, pos: TerrainVec3): TerrainSphereSample
	--- Projects the nearest sphere footprint onto 2D position `pos`.
	function floor(self, pos: TerrainVec2): TerrainSphereFloorSample
end

--- 2D Voronoi biome region field with smooth blends.
declare extern type TerrainRegionsField with
	--- Blended biome candidates at `pos`.
	function at(self, pos: TerrainVec2): { TerrainLayoutCandidate }
end

--- Options for 2D noise and fbm fields.
export type TerrainFieldOptions = {
	--- Explicit layer ID shared across fields that pass the same number.
	read layer: number?,
}

--- Options for a 3D spheres field.
export type TerrainSpheresOptions = {
	--- Explicit layer ID shared across fields that pass the same number.
	read layer: number?,
	--- `{ min, max }` sphere radius range.
	read radius: { number }?,
	--- `{ min, max }` vertical lift as a fraction of radius.
	read lift: { number }?,
	--- Fraction of cells that contain a sphere, in `[0, 1]`.
	read share: number?,
	--- Power bias applied to radius distribution.
	read bias: number?,
	--- Cell center jitter in `[0, 1]`.
	read jitter: number?,
	--- Extra neighbor search margin in centimeters.
	read margin: number?,
	--- Vertical scale relative to horizontal radius.
	read scaleZ: number?,
}

--- Options for a biome regions field.
export type TerrainRegionsOptions = {
	--- Blend width between neighboring regions in centimeters.
	read blend: number,
	--- Cell center jitter in `[0, 0.5]`.
	read jitter: number,
	--- Hash salt for region placement.
	read salt: number,
	--- Number of biomes to distribute across regions.
	read biomes: number,
	--- Hash salt for assigning biomes to regions.
	read biomeSalt: number,
	--- Optional biome index forced at the world origin.
	read origin: BiomeId?,
	--- Optional per-biome relative selection weights.
	read weights: { number }?,
}

--- Display unit for a numeric terrain setting.
export type TerrainSettingUnit = "centimeters" | "degrees" | "percent" | "multiplier"

--- Options for declaring a terrain setting with `Terrain.setting`. @typeparam T Setting value type (`number`, `boolean` or `string`).
export type TerrainSettingOptions<T> = {
	--- Default value used when the player has not changed this setting.
	read default: T,
	--- Ordered choice labels for a string-valued dropdown setting.
	read options: { read [number]: string }?,
	--- Minimum allowed value for a numeric setting.
	read min: number?,
	--- Maximum allowed value for a numeric setting.
	read max: number?,
	--- Increment step for a numeric slider or spinner.
	read step: number?,
	--- Restricts a numeric setting to integers.
	read whole: boolean?,
	--- Display unit (`percent` stores values in `0..1`).
	read unit: TerrainSettingUnit?,
	--- Display label shown in the Terrain Settings menu (defaults to `key`).
	read label: string?,
	--- Group heading for world-level settings.
	read group: string?,
	--- Hover tooltip shown in the Terrain Settings menu.
	read tooltip: string?,
	--- Biome section to place this setting under.
	read biome: string?,
	--- Marks a toggle as the biome's enable switch.
	read enables: boolean?,
}

--- An RGB color constructed with `Color { 0xRRGGBB }`.
declare extern type TerrainColor with
	--- 24-bit RGB hex integer in `0x000000..0xFFFFFF`.
	read hex: number
end

--- Constructs an RGB color from a 24-bit hex integer, e.g. `Color { 0xECF0F4 }`.
declare Color: (spec: { read [number]: number }) -> TerrainColor

--- Map of cover names to swatch lists (`1..8` colors; duplicates increase weight).
export type TerrainCoverMap = { read [string]: { read [number]: TerrainColor } }

--- Named options for `Terrain.bricks`.
export type TerrainBricksOptions = {
	--- Cover index from `Terrain.cover`.
	read cover: number,
	--- Swatch position in `[0, 1)`, clamped to `[0, 0.999]`; defaults to automatic drift.
	read tone: number?,
	--- Brick roughness in `0..7` (defaults to `0`).
	read rough: number?,
	--- Brick grain in `0..3` (defaults to `0`).
	read grain: number?,
	--- Brick blockiness in `0..3` (defaults to `0`).
	read block: number?,
	--- Step height in `0..3` (defaults to `0`).
	read step: number?,
	--- Whether sloped ramps are allowed (defaults to `true`).
	read ramps: boolean?,
	--- Uses smooth tile tops instead of studs (defaults to `false`).
	read tiles: boolean?,
	--- Forces every box top to match (`tiles` = all tiles, otherwise all studs; defaults to `false`).
	read uniformTops: boolean?,
	--- Plates sunk below surrounding ground in `0..3` (defaults to `0`).
	read sink: number?,
	--- Marks the surface as planted ground (defaults to `false`).
	read planted: boolean?,
	--- Sparse tall tuft columns (defaults to `false`).
	read sparse: boolean?,
}

--- Brick appearance outputs for a ground sample.
export type TerrainBricks = {
	--- Cover index from `Terrain.cover`.
	cover: number,
	--- Swatch position in `[0, 1)`, or `-1` for default drift.
	tone: number,
	--- Packed brick shape bits.
	shape: number,
	--- Packed brick surface bits.
	surface: number,
}

--- Configuration table for `Terrain.cutGullies`.
export type TerrainGullyCut = {
	--- Depth of the first gully octave.
	read deep: number,
	--- Depth multiplier per octave.
	read fade: number,
	--- Minimum slope floor for normalizing the across-slope vector.
	read flat: number,
	--- Slope where gullies begin fading in.
	read steepFrom: number,
	--- Slope where gullies reach full depth.
	read steepTo: number,
	--- Sharpens troughs relative to crests.
	read narrow: boolean?,
}

--- Foliage scatter layer registered on a biome.
export type TerrainFoliageLayer = {
	--- Prefab name in the terrain foliage list.
	kind: string,
	--- Boolean filter over biome masks, `Terrain.ground` sets and cover names (e.g. `"open & soil"`).
	on: string?,
	--- Allows placement on steep bare rock.
	onRock: boolean?,
	--- Target scatter density.
	density: number?,
	--- Minimum spacing between instances in centimeters.
	spacing: number?,
	--- Grove clustering strength in `[0, 1]`.
	grove: number?,
	--- Grove patch wavelength in centimeters.
	groveSize: number?,
	--- Fraction of the biome covered by groves.
	groveCover: number?,
	--- Shares grove masks with other layers of the same `groveSize`.
	sharedGroves: boolean?,
	--- Maximum surface slope in degrees.
	maxSlope: number?,
	--- Minimum world height in centimeters.
	minHeight: number?,
	--- Maximum world height in centimeters.
	maxHeight: number?,
	--- Stands on top of bricks rather than sinking into the ground.
	surface: boolean?,
	--- Max instances clumped around one spot.
	clump: number?,
}

--- Outputs returned by a biome's `biome(p)` function.
export type TerrainBiomeOutput = {
	--- 2D biome height above sea level in centimeters.
	read height: number,
	--- Lower bound of the 3D surface band in centimeters above sea level.
	read low: number?,
	--- Upper bound of the 3D surface band in centimeters above sea level.
	read high: number?,
	--- 3D signed distance to the surface (negative inside solid ground).
	read distance: number,
	--- Brick appearance from `Terrain.bricks`, `Terrain.coverOnly`, `Terrain.tuft`, `Terrain.sunk`, or `Terrain.toned`.
	read bricks: TerrainBricks?,
	--- Named masks referenced by foliage `on` filters.
	read masks: { [string]: number | boolean }?,
}

--- Read-only biome metadata passed to `Terrain.registerWorld`'s `biomes` callback.
export type TerrainBiomeMeta = {
	--- Biome name matching the script filename under `biomes/`.
	read name: string,
	--- Display name in the Terrain Settings menu and map.
	read label: string,
	--- Map preview color (`Color { 0xRRGGBB }`), when set.
	read color: TerrainColor?,
	--- Whether this biome is enabled by default in a new world (defaults to `true` when omitted).
	read defaultEnabled: boolean?,
	--- Whether this biome participates in regional Voronoi placement (defaults to `true` when omitted).
	read regional: boolean?,
	--- Whether this biome suppresses sea overrides over its regions (defaults to `false` when omitted).
	read keepWaterOut: boolean?,
}

--- Definition table passed to `Terrain.registerBiome`.
export type TerrainBiomeDefinition = {
	--- Biome name matching the script filename under `biomes/`.
	read name: string,
	--- Display name in the Terrain Settings menu and map.
	read label: string?,
	--- Map preview color (`Color { 0xRRGGBB }`).
	read color: TerrainColor?,
	--- Whether this biome is enabled by default in a new world (defaults to `true`).
	read defaultEnabled: boolean?,
	--- Whether this biome participates in regional Voronoi placement (defaults to `true`).
	read regional: boolean?,
	--- Whether this biome suppresses sea overrides over its regions (defaults to `false`).
	read keepWaterOut: boolean?,
	--- Optional biome-local covers visible to this biome (may shadow global covers).
	read covers: TerrainCoverMap?,
	--- Optional biome-local ground cover sets usable in foliage `on` filters.
	read ground: { read [string]: TerrainCoverSet }?,
	--- Optional biome-local foliage prefabs grown by this biome.
	read prefabs: { TerrainFoliagePrefab }?,
	--- `{ amplitude, wavelength }` pairs in centimeters declaring how much fine detail (`amplitude`) at scale `wavelength` (`0` for always) may vary between coarse terrain samples.
	read unresolved: { { number } },
	--- Foliage scatter layers grown in this biome.
	read foliage: { TerrainFoliageLayer }?,
	--- Function evaluated at each 3D sample point `p` to compute the biome's height, 3D surface distance, brick appearance, and foliage masks.
	read biome: (p: TerrainVec3) -> TerrainBiomeOutput,
}

--- Foliage prefab entry registered on `Terrain.registerWorld` or `Terrain.registerBiome`.
export type TerrainFoliagePrefab = {
	--- Prefab content ID (e.g. `"base:prefabs/foliage/oak/oak_0"` or `"my_mod:foliage/pine"`).
	read prefab: string,
	--- Foliage kind name referenced by biome `foliage` layers (e.g. `"Oak"`).
	read kind: string,
	--- Relative selection weight against other prefabs of the same kind (defaults to `1`).
	read amount: number?,
	--- Plates of the prefab's foot sunk into the ground (defaults to `1`).
	read rootDepth: number?,
	--- Raises terrain under the prefab's lowest bricks so none float (defaults to `true`).
	read raiseTerrain: boolean?,
}

--- Definition table passed to `Terrain.registerWorld` in `world.luau`.
export type TerrainWorldDefinition = {
	--- Ordered list of active biome names under `biomes/`, or a callback that selects them from discovered biomes.
	read biomes: { string } | (discovered: { read [number]: TerrainBiomeMeta }) -> { string },
	--- Biomes whose settings stay in the menu even when disabled.
	read declares: { string }?,
	--- Optional global covers shared by all biomes.
	read covers: TerrainCoverMap?,
	--- Optional global ground cover sets usable in foliage `on` filters.
	read ground: { read [string]: TerrainCoverSet }?,
	--- Optional global foliage prefabs shared across biomes.
	read prefabs: { TerrainFoliagePrefab }?,
	--- Approximate biome region diameter in centimeters.
	read regionSize: number,
	--- Blended biome candidates at position `p`.
	read layout: (p: TerrainVec3) -> { read [number]: TerrainLayoutOutput },
}

--- Cover ID number or cover/set name accepted in a `TerrainCoverSet`.
export type TerrainCoverSetEntry = number | string

--- Single entry or list of entries accepted by `with` and `without` in a `TerrainCoverSet`.
export type TerrainCoverSetList = TerrainCoverSetEntry | { read [number]: TerrainCoverSetEntry }

--- Cover set used in `Terrain.ground`: a list of entries or a `{ with, without }` modifier table.
export type TerrainCoverSet = { read [number]: TerrainCoverSetEntry } | { read with: TerrainCoverSetList } | { read without: TerrainCoverSetList } | { read with: TerrainCoverSetList, read without: TerrainCoverSetList }

--- Active cover IDs by name, populated from `world.luau` and the current biome's `covers`.
export type TerrainCovers = { [string]: number }

--- Named cover sets usable in foliage `on` filters; worlds and biomes populate their own sets.
export type TerrainGroundSets = {
	--- Every cover.
	any: TerrainCoverSet,
	[string]: TerrainCoverSet,
}

--- Terrain-generation scripting API used in `world.luau` and `biomes/*.luau` (separate from the runtime `Terrain` global used in gameplay scripts).
declare Terrain: {
	--- World generation seed.
	read seed: number,
	--- World sea level in centimeters.
	read seaLevel: number,
	--- Active cover IDs by name.
	read cover: TerrainCovers,
	--- Active biome indices by name, from `world.luau`'s `biomes` list.
	read biome: { [string]: BiomeId },
	--- Named cover sets usable in foliage `on` filters.
	ground: TerrainGroundSets,

	--- Constructs a 2D vector `(x, y)` in world centimeters.
	vec2: (x: number, y: number) -> TerrainVec2,
	--- Constructs a 3D vector `(x, y, z)` in world centimeters.
	vec3: (x: number, y: number, z: number) -> TerrainVec3,

	--- Registers a biome definition in a `biomes/*.luau` script.
	registerBiome: (definition: TerrainBiomeDefinition) -> (),
	--- Registers the world layout, biomes, and shared definitions in `world.luau`.
	registerWorld: (definition: TerrainWorldDefinition) -> (),
	--- Marks a 2D `world.luau` function as a shared per-column field cached across the layout and biomes when sampled at `p.xy` (`world.luau` only).
	shared: (fn: (at: TerrainVec2) -> number) -> (at: TerrainVec2) -> number,
	--- Declares a setting in the Terrain Settings menu and returns its active value. @typeparam T Setting value type (`number`, `boolean` or `string`).
	setting: <T>(key: string, options: TerrainSettingOptions<T>) -> T,
	--- Rounds a constant number to float32 precision.
	f32: (x: number) -> number,

	--- 2D gradient noise field with the given `wavelength` in centimeters.
	noise: (wavelength: number, options: TerrainFieldOptions?) -> TerrainNoiseField,
	--- 2D fractal Brownian motion field with `wavelength` in centimeters and `octaves`.
	fbm: (wavelength: number, octaves: number, options: TerrainFieldOptions?) -> TerrainNoiseField,
	--- 3D gradient noise field with the given `wavelength` in centimeters.
	noise3: (wavelength: number) -> TerrainNoise3Field,
	--- 2D Voronoi cell field with cell size `size` in centimeters.
	cell: (size: number) -> TerrainCellField,
	--- 2D square grid field with cell size `size` in centimeters.
	grid: (size: number) -> TerrainGridField,
	--- Directional gully field with wavelength `size` in centimeters.
	gullies: (size: number) -> TerrainGullyField,
	--- Stepped-column field with cell size `size` in centimeters and rotation angle `turn` (radians).
	cubes: (size: number, turn: number) -> TerrainCubesField,
	--- Stepped terrace levels field with wavelength `size` in centimeters, edge softness `soft` in centimeters, and `levels` steps.
	levels: (size: number, soft: number, levels: number) -> TerrainLevelsField,
	--- 3D scattered-spheres field with cell size `size` in centimeters.
	spheres: (size: number, options: TerrainSpheresOptions?) -> TerrainSpheresField,
	--- 2D Voronoi biome regions field with region diameter `size` in centimeters.
	regions: (size: number, options: TerrainRegionsOptions) -> TerrainRegionsField,
	--- Blends `{ biome, share }` overrides over `candidates` (`world.luau` `layout` only).
	override: (candidates: { TerrainLayoutCandidate }, entries: { { number } }) -> { TerrainLayoutCandidate },

	--- Converts a biome height to world Z by adding sea level (or the blended ground in 3D stages).
	surface: (height: number) -> number,
	--- Slope-derived rock steepness in `[0, 1]` (biome scripts only).
	rock: () -> number,
	--- Returns true on steep bare rock (biome brick output only).
	bare: () -> boolean,
	--- Unit 2D Perlin noise at `at`.
	perlin: (at: TerrainVec2) -> number,
	--- Deterministic float in `[0, 1)` for `value`, stream `index` and `salt`.
	hash: (value: number, index: number, salt: number) -> number,
	--- Deterministic float in `[0, 1)` for 3D coordinates `(x, y, z)`.
	hash3: (x: number, y: number, z: number) -> number,
	--- Hashes a strata bed index with `salt` into `[0, numBeds)`.
	bedHash: (value: number, salt: number, numBeds: number) -> number,
	--- Returns the zero-based strata bed index in `[0, numBeds)` for height `z` (in centimeters), given bed `thickness` in centimeters, warp offset `wander`, and hash `salt`.
	bed: (z: number, wander: number, thickness: number, salt: number, numBeds: number) -> number,
	--- Extracts bit range `(id >> shift) & mask` as a number.
	idBits: (id: number, shift: number, mask: number) -> number,

	--- Shapes `x` into flat terraces spaced by `step`, rising smoothly over the top `riser` fraction (`0..1`) of each step.
	terrace: (x: number, step: number, riser: number) -> number,
	--- Smooth Hermite interpolation in `[0, 1]` as `value` moves from `from` to `to`.
	smoothstep: (from: number, to: number, value: number) -> number,

	--- Signed distance from `height` with slope-scaled 3D crags up to `crag` tall.
	crags: (p: TerrainVec3, height: number, crag: number) -> number,
	--- Brick appearance from named options (`cover`, `tone`, `rough`, `grain`, `block`, `step`, `ramps`, `tiles`, `uniformTops`, `sink`, `planted`, `sparse`).
	bricks: (options: TerrainBricksOptions) -> TerrainBricks,
	--- Plain bricks using only `cover`.
	coverOnly: (cover: number) -> TerrainBricks,
	--- Sparse tall grass-tuft bricks with tile tops and no ramps.
	tuft: (cover: number) -> TerrainBricks,
	--- Bricks sunk one plate lower than surrounding ground with square banks.
	sunk: (cover: number) -> TerrainBricks,
	--- Copy of `made` with explicit palette `tone` clamped to `[0, 0.999]`.
	toned: (made: TerrainBricks, tone: number) -> TerrainBricks,
	--- Returns true on patches where ground cover stands up as grass tufts (biome scripts only).
	tufted: (at: TerrainVec2) -> boolean,
	--- Cuts multi-octave directional gullies; returns modified height, summed wave, and max depth.
	cutGullies: (fields: { TerrainGullyField }, cut: TerrainGullyCut, at: TerrainVec2, height: number, slopeX: number, slopeY: number, rough: number) -> (number, number, number),

	--- Returns `layer` with `density` and `spacing` adjusted so grove stands match open-ground averages.
	grow: (layer: TerrainFoliageLayer) -> TerrainFoliageLayer,
	--- Marks `layer` to scatter small surface props on top of bricks (`surface = true`) and returns it.
	strew: (layer: TerrainFoliageLayer) -> TerrainFoliageLayer,
	--- Sets `layer.clump` to place up to `clump` instances around one spot and returns `layer`.
	clumped: (layer: TerrainFoliageLayer, clump: number) -> TerrainFoliageLayer,
	--- Configures `layer` for sparse shared groves (`groveCover = 0.22`, `sharedGroves = true`) and returns it.
	oasis: (layer: TerrainFoliageLayer) -> TerrainFoliageLayer,
	--- Configures `layer` for dense shared forests (`groveCover = 0.3`, `sharedGroves = true`) and returns it.
	forest: (layer: TerrainFoliageLayer) -> TerrainFoliageLayer,
}
