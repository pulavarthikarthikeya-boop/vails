FROZEN CRYPT — FREE 16x16 TOP-DOWN TILESET
RetroLabStudioCo - furkan90x.itch.io
Original code-drawn pixel art. No AI-generated, traced or downloaded artwork.
A new biome drawn from scratch: none of these tiles, props or animation frames
are in the paid Fantasy Dungeon Tileset (and none of its art is in here).
Native 16x16 tiles; sheets/tileset_32.png is an exact nearest-neighbour 2x copy.
Drawn from the same series palette as our Fantasy Dungeon Tileset plus frost
colours. palette.gpl lists exactly the 40 colours used in this pack's PNGs.
Made for 32x32 characters (2x2 tiles): the example maps are checked so that a
2x2-tile character can reach every room, door and chest (only 1-tile-wide strips
along walls and water stay too narrow for it).

CONTENTS (counted from manifest.json; nothing is counted twice)
| Metric | Count |
| --- | --- |
| floor_materials | 3 |
| floor_variants | 8 |
| ice_floor_variants | 8 |
| snow_floor_variants | 4 |
| snow_autotiles | 47 |
| terrain_families | 3 |
| autotile_combinations | 47 |
| wall_top_autotiles | 47 |
| wall_front_tiles | 22 |
| liquid_autotiles | 47 |
| liquid_surface_fills | 3 |
| static_tiles | 136 |
| animated_liquid_tiles | 50 |
| animated_liquid_frames | 400 |
| props | 30 |
| animations | 9 |
| animation_frames | 69 |
| ambient_animations | 6 |
| interaction_animations | 2 |
| trap_animations | 1 |
| wall_mounted_objects | 3 |
| multi_tile_objects | 22 |
| example_maps | 5 |
| original_pieces | 225 |
| total_frames | 635 |
| palette_colours | 49 |
| added_colours | 15 |
| used_colours | 40 |
| shadow_sprites | 33 |
| light_pool_sprites | 4 |

How to read the numbers:
- static_tiles = 8 frost-stone + 8 ice + 4 snow floor tiles
  + 47 ice-wall blob tiles + 47 snow-over-stone blob tiles + 22 wall-front tiles.
- v2 additions: glare ice (floor_ice_00..03), cracked ice (floor_icecrack_00..03), packed snow
  (floor_snow_00..03), snow_<mask>.png 47-blob snow layer (draw on a layer ABOVE the floor; edges
  are transparent so any stone variant shows through), shadows/<prop>_shadow.png (33 ground
  shadows: draw under the prop at the same top-left, 35-50% opacity), lights/ (4 light pools:
  3 filled steps, dithered step edges, dark-to-bright colours; draw centred on a lantern, brazier or
  candle with Add blend, or as a plain overlay at 30-50% opacity. They use the same 3-step falloff
  as the light baked into the screenshots).
- animated_liquid_tiles = 47 icy-water blob tiles + 3 large-area surface fills,
  8 frames each. They are NOT counted as animations.
- animations = 9 real object animations (listed below).
- original_pieces = every tile, prop and animation above, each counted once.

TILE INDEX (atlas column,row and Tiled tile id in Tiled/tiles.tsx)
Floor "frost stone" (8 variants: 00 clean, 01 clean, 02 clean, 03 clean, 04 snow patch, 05 cracked, 06 ice puddle, 07 hoarfrost):
  floor_frost_00             atlas  0,0  id    0  16x16
  floor_frost_01             atlas  1,0  id    1  16x16
  floor_frost_02             atlas  2,0  id    2  16x16
  floor_frost_03             atlas  3,0  id    3  16x16
  floor_frost_04             atlas  4,0  id    4  16x16
  floor_frost_05             atlas  5,0  id    5  16x16
  floor_frost_06             atlas  6,0  id    6  16x16
  floor_frost_07             atlas  7,0  id    7  16x16
  floor_ice_00               atlas  8,19 id  616  16x16
  floor_ice_01               atlas  9,19 id  617  16x16
  floor_ice_02               atlas 10,19 id  618  16x16
  floor_ice_03               atlas 11,19 id  619  16x16
  floor_icecrack_00          atlas 12,19 id  620  16x16
  floor_icecrack_01          atlas 13,19 id  621  16x16
  floor_icecrack_02          atlas 14,19 id  622  16x16
  floor_icecrack_03          atlas 15,19 id  623  16x16
  floor_snow_00              atlas 16,19 id  624  16x16
  floor_snow_01              atlas 17,19 id  625  16x16
  floor_snow_02              atlas 18,19 id  626  16x16
  floor_snow_03              atlas 19,19 id  627  16x16
  All floor variants share the same edge pixels: mix them freely, no seams.
Ice wall top, 47-blob: wall_ice_<mask>.png, first id 8 (see manifest.json for every mask).
Icy water, 47-blob, animated: animations/liquid/icewater_<mask>.png, first id 77.
Surface fills: icewater_surface_01..03 — use ONLY inside a fully filled water area
  (their outer pixel ring matches icewater_255 in every frame).
Wall fronts: tiles/wall_front_<upper|lower>_<LR>.png, first id 55 (see WALL FRONTS).

PROPS (30, whole sprites, props/)
  ice_block              16x16  floor
  frozen_adventurer      16x32  floor
  ice_spikes             16x16  floor
  ice_column             16x32  floor
  snowdrift              16x16  floor
  snowdrift_large        32x16  floor
  frost_rune_circle      32x32  decal
  bedroll                16x32  floor
  supply_sled            32x16  floor
  pickaxe_in_ice         16x16  floor
  frozen_shrub           16x16  floor
  ice_shards             16x16  floor
  mammoth_tusks          32x32  floor
  frozen_cascade         16x32  wall
  broken_pillar          16x32  floor
  rune_altar             32x32  floor
  skeleton_remains       32x16  floor
  ice_crystal_small      16x16  floor
  explorer_tent          32x32  floor
  frozen_barrel          16x16  floor
  iron_chest             16x16  floor
  candle_cluster         16x16  floor
  tombstone              16x16  floor
  sarcophagus            16x32  floor
  bone_pile              16x16  floor
  frozen_crate           16x16  floor
  crypt_urn              16x16  floor
  ice_stalagmite         16x16  floor
  frozen_banner          16x32  wall
  cold_campfire          16x16  floor

ANIMATIONS (9, animations/<name>.png strips + animations/frames/)
  spirit_lantern         16x32  8 frames x 120 ms  (ambient, floor)
  frost_obelisk          16x32  8 frames x 140 ms  (ambient, floor)
  frozen_chest_opening   16x16  6 frames x 120 ms  (interaction, floor)
  crypt_door_opening     32x32  7 frames x 110 ms  (interaction, wall)
  icicle_trap            16x32  8 frames x 100 ms  (trap, floor)
  ice_crystal_glint      16x32  8 frames x 110 ms  (ambient, floor)
  rune_circle_pulse      32x32  8 frames x 120 ms  (ambient, decal)
  brazier                16x32  8 frames x 100 ms  (ambient, floor)
  snowfall               32x32  8 frames x 120 ms  (ambient, overlay)
"interaction" strips play ONCE under your game logic: frame 0 is the closed state,
the last frame is the open state (no separate static copies are shipped).
"ambient" and "trap" strips loop.

AUTOTILE CONTRACT - 47-TILE BLOB
Eight neighbours: N=1 E=2 S=4 W=8 NE=16 SE=32 SW=64 NW=128.
A diagonal counts only when both adjacent cardinal neighbours exist; the 256 raw
masks normalize to exactly 47 tiles (the same rule as Fantasy Dungeon Tileset).
Three complete families: ice wall top, icy water and snow over stone (v2). Convex
corners are rounded with transparent pixels: lay floors first, then snow, water and
walls on their own layers.

WALL FRONTS (2 tiles high)
Paint them on the two floor rows directly SOUTH of any wall whose south side is open:
"upper" on the first row (icicles under the cap), "lower" on the second (snow bank).
<LR> = left and right neighbour of that front cell: c = the front continues,
i = a wall (inside corner, shaded, snow piles up), o = open floor (wall end, lit edge).
A room's north wall is: ic, cc ... cc, ci. cc2 (cracked block) and cc3 (frozen seep)
are optional middle pieces; use the same suffix on the upper and the lower row.
Wall-mounted objects (frozen_cascade, crypt_door_opening) sit exactly on the two front rows.

EXAMPLE MAPS (5)
  examples/frozen_crypt.tmx  (Frozen Crypt, 20x15)
  examples/frozen_lake.tmx  (Frozen Lake, 24x16)
  examples/sealed_vault.tmx  (Sealed Vault, 20x14)
  examples/snow_camp.tmx  (Snow Camp, 22x16)
  examples/rune_sanctum.tmx  (Rune Sanctum, 20x15)
Each map ships as Tiled .tmx and engine-independent .json (layers + props).
Automated checks: no two objects share a cell or touch (at least 2 px apart in
every animation frame), floor objects stand on free floor, wall objects sit on
the two front rows with free floor below them, doors and chests are reachable
by a 2x2 character.

TILED (1.5+)
Tiled/tiles.tsx uses ../sheets/tileset_16.png and has three MIXED Wang sets
(ice_wall, icewater, snow). Wang IDs are N,NE,E,SE,S,SW,W,NW. The isolated piece
(mask 000) is not in the Wang sets because a mixed set cannot express a lone
centre; place wall_ice_000 / icewater_000 / snow_000 by hand. Water tiles carry their
8-frame animation. Ice walls and wall fronts have full-cell collision objects.
Tiled/props.tsx is an image collection for whole props and animated objects:
put them on an OBJECT layer (bottom-left alignment), as in the example maps.

GODOT 4 (4.0+; the sample uses TileMap, which still loads in 4.3+)
Open project.godot (the package folder is the project root) and run
Godot/example.tscn. Godot/frozen_crypt.tres uses res://sheets/tileset_16.png:
terrain set 0 = ice_wall, terrain set 1 = icewater, terrain set 2 = snow (MATCH_CORNERS_AND_SIDES,
eight explicit peering bits, isolated tile included). Surface fills are extra
icewater centre tiles with a lower probability, so terrain painting mixes them in.
Ice walls and wall fronts have full-cell collision (physics layer 0).
Animated tiles have frame timings. Nearest filtering is set in project.godot.
Multi-cell props in the atlas are anchored at their top-left cell; the example
script places whole props as AnimatedSprite2D nodes at exact pixel positions.

UNITY / OTHER ENGINES
Import PNGs as Sprite (2D and UI), Filter Mode Point, Compression None,
Pixels Per Unit 16 (or 32 for tileset_32.png). Slice the atlas on a 16 px grid;
slice props with the width/height from manifest.json. Strips have no spacing.

WANT MORE? - THE FULL FANTASY DUNGEON TILESET (paid, separate pack)
https://furkan90x.itch.io/fantasy-dungeon-tileset
Same 16x16 grid, same palette and the same autotile rules, so this free biome
and the full pack can be painted into one map. Different content: nothing below
is included in this free pack. Numbers are from the full pack's own README.
| | Frozen Crypt (free) | Fantasy Dungeon Tileset (full) |
| --- | --- | --- |
| Tiles (16x16 grid) | 183 | 355 |
| Floor tiles | 20 | 64 |
| Complete 47-blob terrain families | 3 | 5 |
| Blob autotiles | 141 | 235 |
| Wall-front tiles (2 tiles high) | 22 | 56 |
| Props | 30 | 133 |
| Object animations | 9 | 22 |
| Animated liquid tiles | 50 | 102 |
| Shadow sprites | 33 | 97 |
| Prefab rooms | 0 | 8 |
| Example maps | 5 | 4 |
Full pack materials: stone / brick / wood / carpet floors; stone and obsidian
walls; pit, water and lava - plus doors, chests, traps, torches and furniture.

FILES
tiles/ static tiles, props/ static props, animations/ strips (+ frames/, liquid/),
sheets/ atlases, Tiled/, Godot/, examples/, manifest.json (exact metadata),
palette.gpl, LICENSE.txt. The ZIP uses sorted paths and fixed timestamps.
