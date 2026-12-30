# Codex ile Godot’ta modüler kemerleri birleştirin

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · **Türkçe** · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Codex’ten Tripo Studio MCP ile dokulu bir kemer oluşturup GLB’yi res://assets/ içine kaydetmesini isteyin. 2 m aralıkla dizilen ayakların kesitinde 93 mm boşluk kalır. İki parça bu arayı kapatır.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Örneği yerel olarak çalıştırın

Godot 4.7.2 ile komutları çalıştırın veya project.godot dosyasını içe aktarıp demo.tscn içinde F6’ya basın. G kılavuzları açar, Boşluk hatayı gösterir, R sıfırlar.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Kontrol edilecek noktalar

Işınlar üç geçitten geçer, altı ayağa ve iki ek parçaya çarpar. Boşluk bir kemeri 18 cm kaydırır.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Ölçüm sonuçları](docs/results.md) · [İş akışı ve sorun giderme](docs/workflow.md) · [Ajan talimatları](SKILL.md)

## Kendi modelinizi oluşturun

Bağımlılıkları yükledikten sonra örneği çevrimdışı çalıştırabilirsiniz. Yeni model için uyumlu bir ajanda Tripo Studio MCP kullanın. Yalnızca bağlantı kurulmamışsa aşağıdaki isteği yapıştırın.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Tarayıcıda oturum açıp araçları kontrol edin. Bulut görevinden önce girdileri ve tahmini kredi tutarını doğrulayın. Sohbette oturum bilgilerinizi paylaşmayın.

[Tripo Studio MCP · Bağlantı kılavuzu](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Yapay zekâ ile üretilen örnek](NOTICE.md) · [JSON](docs/run.json)
