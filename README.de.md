# Modulare Bögen in Godot mit Codex verbinden

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **Deutsch** · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Lass Codex den texturierten Bogen mit Tripo Studio MCP exportieren und die GLB unter res://assets/ speichern. Trotz 2-m-Raster bleiben im Pfeilerquerschnitt rund 93 mm frei. Zwei Einsätze schließen die Lücken.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Beispiel lokal ausführen

Starte die Befehle im Projektordner mit Godot 4.7.2 oder importiere project.godot und drücke in demo.tscn F6. G zeigt Hilfslinien, die Leertaste den Fehler, R setzt zurück.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Was du prüfen solltest

Drei Durchgänge bleiben frei. Sechs Pfeiler und zwei Einsätze stoppen die Strahlen. Die Leertaste versetzt einen Bogen um 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Messwerte](docs/results.md) · [Ablauf und Fehlerbehebung](docs/workflow.md) · [Anleitung für den Agenten](SKILL.md)

## Eigenes Modell erstellen

Nach der Einrichtung läuft das Beispiel offline. Für ein eigenes Modell kannst du Tripo Studio MCP in einem kompatiblen Agenten nutzen. Kopiere die folgende Anfrage nur, wenn die Verbindung noch fehlt.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Melde dich im Browser an und prüfe die Werkzeuge. Bestätige Eingaben und geschätzte Credits vor dem Start eines Cloud-Auftrags. Teile keine Zugangsdaten im Chat.

[Tripo Studio MCP · Einrichtung](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [KI-generiertes Beispiel](NOTICE.md) · [JSON](docs/run.json)
