# Godot 里三座拱门已经对齐，为什么还会漏光

[English](results.md) · **简体中文** · [返回项目](../README.zh.md)

**包围盒贴合，柱身仍可能有缝。** 当前模型底座比柱身宽。相邻底座正好相接时，右侧拼缝在离地 0.5 m 处仍宽 92.82 mm。示例给两处接缝各加一条 140 mm 宽的嵌条，并为嵌条添加碰撞体。

| 检查项 | 正常拼接 | 右侧拱门故意错开 |
| --- | ---: | ---: |
| 包围盒间隙 | 0 mm | 180 mm |
| 右侧离地 0.5 m 的原始缝宽 | 92.82 mm | 272.82 mm |
| 加嵌条后未遮住的宽度 | 0 mm | 155.62 mm |
| 门洞中心射线通过 | 3/3 | 3/3 |
| 柱身命中 | 6/6 | 6/6 |

[加嵌条前](before-insets.png) · [正常场景](clean.png) · [错位反例](problem.png)

## 换上自己的模块

用干净项目副本跑下面的检查。场景由 Codex 配合 Tripo Studio MCP 制作，导入和重开使用 Godot 4.7.2。打开可视化示例后，按 G 显示辅助线，空格切换错位版本，R 复位。

```sh
godot --headless --editor --import
godot --headless -- --test
godot --headless -- --reopen
godot --headless -- --save
godot --headless --script scripts/review.gd
```

`--save` 会在 `res://` 下新建 `fitted_arch.tscn`。已有同名文件时，脚本会拒绝覆盖。最后一步用新进程重开，还会在内存里移除一个材质，确认检查能发现缺图。

如果自己的门洞过窄，先按实际角色尺寸补测通行，再调碰撞体。中心单条射线只能说明该条路径畅通。如果仍然漏光，先换到出问题的高度测截面，再调整嵌条位置和宽度。样例只验证选定截面，未将顶点焊成封闭网格。

[实测 JSON](tests.json) · [场景检查代码](../scripts/review.gd) · [Codex 操作示例](workflow.md)
