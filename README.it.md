# Unisci archi modulari in Godot con Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · **Italiano** · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Chiedi a Codex di esportare un arco con texture tramite Tripo Studio MCP e salvare il GLB in res://assets/. Sulla griglia di 2 m la sezione dei pilastri mostra ancora 93 mm di spazio. Due inserti coprono i giunti.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Eseguire l’esempio in locale

Con Godot 4.7.2 esegui i comandi o importa project.godot e premi F6 in demo.tscn. G mostra le guide, Spazio simula il difetto e R ripristina la scena.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Cosa controllare

I raggi attraversano tre aperture e colpiscono sei pilastri e due inserti. Spazio sposta un arco di 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Risultati delle misurazioni](docs/results.md) · [Procedura e risoluzione dei problemi](docs/workflow.md) · [Istruzioni per l’agente](SKILL.md)

## Creare un modello

Dopo aver installato le dipendenze, l’esempio funziona offline. Per creare un modello, usa Tripo Studio MCP con un agente compatibile. Incolla la richiesta qui sotto solo se non è ancora collegato.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Accedi dal browser e verifica gli strumenti. Conferma i dati e la stima dei crediti prima di avviare un’attività nel cloud. Non condividere credenziali nella chat.

[Tripo Studio MCP · Guida alla connessione](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Esempio generato con IA](NOTICE.md) · [JSON](docs/run.json)
