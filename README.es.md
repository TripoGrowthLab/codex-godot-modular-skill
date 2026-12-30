# Une arcos modulares en Godot con Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Español** · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Pide a Codex que exporte un arco con texturas mediante Tripo Studio MCP y guarde el GLB en res://assets/. Con una cuadrícula de 2 m aún quedan 93 mm entre los pilares a la altura medida. Dos piezas cubren los huecos.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Ejecutar el ejemplo en local

Con Godot 4.7.2, ejecuta estos comandos o importa project.godot y pulsa F6 en demo.tscn. G muestra las guías, Espacio activa el fallo y R reinicia.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Qué comprobar

Los rayos cruzan los tres pasos y chocan con seis pilares y dos piezas de unión. Espacio desplaza un arco 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Resultados medidos](docs/results.md) · [Pasos y solución de problemas](docs/workflow.md) · [Instrucciones del agente](SKILL.md)

## Crear tu propio modelo

Tras instalar las dependencias, el ejemplo funciona sin conexión. Para crear un modelo, usa Tripo Studio MCP con un agente compatible. Copia la petición de abajo solo si aún no está conectado.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Inicia sesión en el navegador y comprueba las herramientas. Confirma los datos de entrada y el coste estimado en créditos antes de usar la nube. No compartas credenciales en el chat.

[Tripo Studio MCP · Guía de conexión](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Ejemplo generado con IA](NOTICE.md) · [JSON](docs/run.json)
