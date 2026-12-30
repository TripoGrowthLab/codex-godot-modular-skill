# ประกอบซุ้มโค้งใน Godot ด้วย Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · **ไทย**

ขอให้ Codex ส่งออกซุ้มพร้อมพื้นผิวผ่าน Tripo Studio MCP แล้วเก็บ GLB ใน res://assets/ แม้จัดตามกริด 2 เมตร หน้าตัดเสายังมีช่องว่าง 93 มม. ใช้ชิ้นแทรกสองชิ้นปิดรอยต่อ

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## รันตัวอย่างบนเครื่อง

ใช้ Godot 4.7.2 เรียกคำสั่งด้านล่าง หรือนำเข้า project.godot แล้วกด F6 ใน demo.tscn กด G เพื่อดูเส้นช่วยวัด กดเว้นวรรคเพื่อดูตัวอย่างข้อผิดพลาด และกด R เพื่อรีเซ็ต

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## สิ่งที่ต้องตรวจสอบ

รังสีต้องผ่านช่องเปิดสามช่องและชนเสาหกต้นกับชิ้นแทรกสองชิ้น กดเว้นวรรคเพื่อเลื่อนซุ้มหนึ่งซุ้ม 18 ซม.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[ผลการวัด](docs/results.md) · [ขั้นตอนและการแก้ปัญหา](docs/workflow.md) · [คำแนะนำสำหรับเอเจนต์](SKILL.md)

## สร้างโมเดลของคุณเอง

เมื่อติดตั้งเครื่องมือแล้วจะรันตัวอย่างแบบออฟไลน์ได้ หากต้องการสร้างโมเดลใหม่ ให้ใช้ Tripo Studio MCP ในเอเจนต์ที่รองรับ วางคำขอด้านล่างเฉพาะเมื่อยังไม่ได้เชื่อมต่อ

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

เข้าสู่ระบบผ่านเบราว์เซอร์แล้วตรวจสอบรายการเครื่องมือ ยืนยันข้อมูลนำเข้าและจำนวนเครดิตโดยประมาณก่อนเริ่มงานบนคลาวด์ อย่าส่งข้อมูลเข้าสู่ระบบในแชต

[Tripo Studio MCP · วิธีเชื่อมต่อ](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [ตัวอย่างที่สร้างด้วย AI](NOTICE.md) · [JSON](docs/run.json)
