# Modular arches, with a repeatable join test

## Ask Codex for one scene

```text
Read the local SKILL.md and inspect this Godot project. Use the included arch.glb first. Assemble three linked instances on a two-metre grid. Show the profile gap 0.5 m above the ground, test both joints and shoot a ray through each doorway. Save a new scene only if all checks pass. Do not overwrite existing work.
```

Open this repository in a fresh folder. With Godot 4.7.2 on PATH, run the [quick start](../README.md). Press G to show the guides. Drag to orbit, scroll to zoom, Space to switch to the bad placement and R to reset. The material and collision checks run after a saved scene is loaded from `user://`. The viewer and its floor are separate from the reusable asset.

## Write a project asset

```sh
godot --headless -- --save
godot --headless --script scripts/review.gd
```

This creates `res://fitted_arch.tscn` once, refuses to replace it, then tests it in another process. The review also removes a material in memory. A failed map check on this deliberate change is expected. The on-disk scene stays intact. Drag the saved scene into another scene in this project.

Each bay rotates from +X to +Z, scales uniformly to two metres and sits on Y=0. Its imported normals and textures stay with the linked GLB. The three centers are at −2, 0 and +2 m. A triangle collider on each static body keeps its opening clear. Use a simpler collider if your profiler shows a cost.

The bounds touch because the bases are wider than the shafts. At 0.5 m above the floor the original horizontal profiles are 92.82 mm apart. Two 140 mm wide insets back those joints, with matching collision boxes. This helps at the sampled height. The script does not weld vertices, test every height or certify a watertight mesh. Recalibrate the section, doorway rays, inset positions and widths when changing the art.

![Before adding the insets](before-insets.png)

In this earlier image, the overlay refers only to bounding boxes. Notice the gaps. The final check also measures uncovered profile width.

## Replace the bundled model

For cloud generation, connect a compatible client to Tripo Studio MCP and check the estimate first. The [measured run](run.json) contains the original prompt. After confirmation, ask Codex to use `tripo_generate_model`, check completion and export a textured GLB. Save the file under a **new** name such as `res://assets/custom.glb`. Use a decoded, self-contained GLB compatible with the Godot importer. A compressed variant may need conversion. Reimport before running.

```sh
godot --headless --editor --import
godot --headless -- --input=res://assets/custom.glb
```

If the fit check fails, read the `FITTED` record. A new input may legitimately require different constants in [fit.gd](../scripts/fit.gd). Keep the sample and test its original values separately. For the final project, use a fresh branch, copy the approved GLB and any extracted texture files into that project, then import and generate the scene **there**. The saved scene links to its resources. Copying only the .tscn will drop dependencies.

[Godot PackedScene](https://docs.godotengine.org/en/stable/classes/class_packedscene.html) · [Physics probes](https://docs.godotengine.org/en/stable/classes/class_physicsdirectspacestate3d.html)


## Using the task skill

Download this repository, or clone it into a new directory.

```sh
git clone https://github.com/TripoGrowthLab/codex-godot-modular-skill.git
```

Open the folder in a coding agent that supports local files and ask it to read [SKILL.md](../SKILL.md) and run only the bundled sample first. To register it permanently, follow your client's skill installation instructions and keep the example files alongside the skill. The Studio connector and this local project are separate installations. A chat that cannot access local files can still help you follow the steps manually.
