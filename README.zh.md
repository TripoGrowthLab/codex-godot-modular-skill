# 让 Codex 把模块拱门拼进 Godot 场景

[English](README.md) · **简体中文** · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

让 Codex 用 Tripo Studio MCP 导出带贴图的拱门，把 GLB 放进 res://assets/，再按 2 米网格拼装。包围盒对齐后，柱子截面仍有约 93 毫米的缝。样例用两块嵌条覆盖接缝。

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## 先跑本地样例

在项目目录用 Godot 4.7.2 运行下方命令。也可以导入 project.godot，打开 demo.tscn 后按 F6。G 显示辅助线，空格切换故障样例，R 复位。

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## 验收要点

三道门洞都应畅通，六根柱子和两条嵌条应能挡住测试射线。按空格让一座拱门错开 18 厘米。

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

想把场景放进项目，在新副本执行 `godot --headless -- --save`，得到 `res://fitted_arch.tscn`。命令遇到同名文件就停止。保留项目中的 GLB 和贴图。

[实测结果与排错](docs/results.zh.md) · [操作步骤与排错](docs/workflow.md) · [智能体操作指引](SKILL.md)

## 换成自己的模型

装好依赖后可以离线运行样例。想自己生成时，在兼容的智能体中使用 Tripo Studio MCP。尚未连接时，复制下面的安装指令。

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

在浏览器里登录，先检查工具是否可用。提交云端任务前，确认输入和预计消耗的积分。不要在聊天中发送任何凭据。

[Tripo Studio MCP · 接入说明](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [AI 生成样例](NOTICE.md) · [JSON](docs/run.json)
