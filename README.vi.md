# Ghép vòm mô-đun trong Godot với Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · **Tiếng Việt** · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Yêu cầu Codex xuất vòm có vật liệu bằng Tripo Studio MCP và lưu GLB vào res://assets/. Dù đã căn theo lưới 2 m, mặt cắt trụ vẫn hở 93 mm. Hai thanh chèn che các khe này.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Chạy ví dụ trên máy

Dùng Godot 4.7.2 chạy các lệnh hoặc nhập project.godot rồi nhấn F6 trong demo.tscn. G bật đường dẫn, phím cách tạo lỗi, R đặt lại.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Nội dung cần kiểm tra

Tia đi qua ba lối mở và chạm sáu trụ cùng hai thanh chèn. Phím cách dịch một vòm 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Kết quả đo](docs/results.md) · [Quy trình và khắc phục sự cố](docs/workflow.md) · [Chỉ dẫn cho tác nhân](SKILL.md)

## Tạo mô hình của bạn

Sau khi cài các phần phụ thuộc, bạn có thể chạy ví dụ ngoại tuyến. Để tạo mô hình mới, hãy dùng Tripo Studio MCP trong một tác nhân tương thích. Chỉ dán yêu cầu dưới đây nếu chưa kết nối.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Đăng nhập qua trình duyệt và kiểm tra các công cụ. Xác nhận dữ liệu đầu vào và số tín dụng ước tính trước khi chạy tác vụ trên đám mây. Không cung cấp thông tin đăng nhập trong cuộc trò chuyện.

[Tripo Studio MCP · Hướng dẫn kết nối](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Ví dụ do AI tạo](NOTICE.md) · [JSON](docs/run.json)
