# Save, reopen and measure

**English** · [简体中文](results.zh.md)

**Why is there daylight between two snapped arches?** The bases touch, but the posts are narrower. The right joint has a 92.82 mm gap at half a metre above the floor, even with zero gap between the bounding boxes.

Press **G** to see the guides and **Space** to shift the right bay. Compare [the untrimmed joint](before-insets.png), [the fitted scene](clean.png) and [the shifted bay](problem.png). The center rays clear the doors in both placements. Inspect the joint at the actual height of the gap before changing a collider.

## Measurements after reopening

Godot 4.7.2 stable, macOS, Compatibility renderer. The sample was generated with Tripo Studio MCP from Codex. It was imported into a fresh project copy without the .godot cache. The checks ran both before and after a process restart. All lengths use Godot units treated as metres.

| Check | Fitted | Right bay shifted |
| --- | ---: | ---: |
| Maximum bounds gap | 0 mm | 180 mm |
| Right joint before trim at 0.5 m | 92.82 mm | 272.82 mm |
| Uncovered at that joint after trim | 0 mm | 155.62 mm |
| Clear center rays | 3 of 3 | 3 of 3 |
| Rays hitting posts | 6 of 6 | 6 of 6 |
| Inset collision samples | 6 of 6 | 6 of 6 |
| Mapped imported surfaces | 3 of 3 | 3 of 3 |

All collision rays can succeed while the grid is wrong. The visual mesh count is 3 × 7,464 triangles plus 24 triangles for two inserts. A center ray is not a character-sized clearance test. The section test compares projected extents on X rather than volume overlap.

[Recorded JSON](tests.json) · [Scene](clean.png) · [Deliberate failure](problem.png)

## Repeat the acceptance checks

```sh
godot --headless --editor --import
godot --headless -- --test
godot --headless -- --reopen
godot --headless -- --save
godot --headless --script scripts/review.gd
```

The test loads the saved scene without reusing the PackedScene cache and waits for physics. It accepts the initial and restored placement and rejects the shifted one. A separate process opens the res:// copy. It removes one surface material in memory to prove the texture check responds. The checks require albedo, normal, roughness and metallic texture bindings. They do not judge artistic quality.

We also passed a missing GLB path and attempted a second save to the same file. Both returned a failure status and the existing scene was unchanged. The viewer captures above came from the Godot viewport. To capture your own, run `godot --resolution 1280x800 -- --capture=preview.png` with a new output name. Add `--control --guide` after the separator to show the negative case.
