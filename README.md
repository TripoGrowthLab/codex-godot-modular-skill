# Use Codex to fit modular arches in Godot

**English** · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Have Codex export a textured arch through Tripo Studio MCP, put the GLB in res://assets/ and build a Godot scene on a 2 m grid. Our grid aligned, but a slice through the posts exposed a 93 mm gap. Two insets cover the joins.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Run the sample locally

Use Godot 4.7.2 in the project folder. Run the commands below or import project.godot and press F6 with demo.tscn open. Press G for guides, Space for a deliberately bad fit and R to reset.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## What to check

Three openings must stay clear. The six posts and two insets must block the test rays. Space shifts one arch 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

To write a reusable scene, run `godot --headless -- --save` in a fresh copy. This creates `res://fitted_arch.tscn` once. The GLB and its textures must stay in the project.

[Measured results](docs/results.md) · [Workflow and troubleshooting](docs/workflow.md) · [Agent instructions](SKILL.md)

## Make a new asset

The example is ready to run offline after setup. To create your own version, use Tripo Studio MCP in a compatible agent. Paste the setup request below only if the service is missing.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Sign in through the browser and verify the tools first. Confirm inputs and the credit estimate before a cloud task. Never put credentials in chat.

[Tripo Studio MCP · Setup guide](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [AI-generated sample](NOTICE.md) · [JSON](docs/run.json)
