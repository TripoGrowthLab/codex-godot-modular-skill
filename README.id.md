# Susun lengkungan modular di Godot dengan Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · **Bahasa Indonesia** · [ไทย](README.th.md)

Minta Codex mengekspor lengkungan bertekstur lewat Tripo Studio MCP dan menyimpan GLB di res://assets/. Pada kisi 2 m, penampang tiang masih menunjukkan celah 93 mm. Dua sisipan menutup celah itu.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Jalankan contoh di komputer

Jalankan perintah dengan Godot 4.7.2 atau impor project.godot lalu tekan F6 di demo.tscn. G menampilkan panduan, Spasi memicu kesalahan dan R mengatur ulang.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Hal yang perlu diperiksa

Sinar melewati tiga bukaan dan mengenai enam tiang serta dua sisipan. Spasi menggeser satu lengkungan sejauh 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Hasil pengukuran](docs/results.md) · [Panduan dan pemecahan masalah](docs/workflow.md) · [Petunjuk untuk agen](SKILL.md)

## Buat model sendiri

Setelah dependensi terpasang, contoh dapat dijalankan secara luring. Untuk membuat model baru, gunakan Tripo Studio MCP di agen yang kompatibel. Tempel permintaan berikut hanya jika belum terhubung.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Masuk melalui peramban dan periksa daftar alat. Konfirmasikan masukan dan perkiraan kredit sebelum memulai tugas cloud. Jangan bagikan informasi masuk di obrolan.

[Tripo Studio MCP · Panduan koneksi](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Contoh buatan AI](NOTICE.md) · [JSON](docs/run.json)
