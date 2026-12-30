# Połącz modułowe łuki w Godot z Codex

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · **Polski** · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Poproś Codex o eksport łuku z teksturami przez Tripo Studio MCP i zapis GLB w res://assets/. Mimo siatki 2 m na przekroju filarów widać 93 mm przerwy. Dwie wstawki zakrywają szczeliny.

![Godot 4.7.2 · Modular arches, with a repeatable join test](docs/clean.png)

## Uruchom przykład lokalnie

W Godot 4.7.2 uruchom polecenia lub zaimportuj project.godot i naciśnij F6 w demo.tscn. G włącza linie pomocnicze, spacja pokazuje błąd, R przywraca ustawienia.

```sh
godot --headless --editor --import
godot --headless -- --test
godot
```

## Co sprawdzić

Promienie przechodzą przez trzy otwory i trafiają w sześć filarów oraz dwie wstawki. Spacja przesuwa łuk o 18 cm.

`2 × 92.82 mm → 2 × 0.00 mm @ 0.50 m` · `3/3` · `6/6` · [JSON](docs/tests.json) · [GLB](assets/arch.glb)

![Godot · ✗](docs/problem.png)

[Wyniki pomiarów](docs/results.md) · [Instrukcje i rozwiązywanie problemów](docs/workflow.md) · [Instrukcje dla agenta](SKILL.md)

## Utwórz własny model

Po zainstalowaniu zależności przykład działa bez internetu. Aby utworzyć nowy model, użyj Tripo Studio MCP w zgodnym agencie. Wklej poniższe polecenie tylko wtedy, gdy nie masz jeszcze połączenia.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Zaloguj się w przeglądarce i sprawdź listę narzędzi. Przed zadaniem w chmurze potwierdź dane wejściowe i szacowany koszt w kredytach. Nie podawaj danych logowania na czacie.

[Tripo Studio MCP · Konfiguracja](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m17_a_readme_v1) · [Przykład wygenerowany przez AI](NOTICE.md) · [JSON](docs/run.json)
