# ⚽ ARA 5474 · Curador · Deportes para Niños

[![CI](https://github.com/allyxzs/ara5474/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5474/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5474/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5474/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5474/)

## Acerca de
Agente local-first y trilingüe para **Deportes para Niños** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- ⚽ Metas de deportes para niños
- ⚽ Kit de deportes para niños
- ⚽ Calendario de deportes para niños
- ⚽ Favoritos de deportes para niños

## Captura
![ARA 5474 screenshot](docs/screenshot.png)

## Demostración
![ARA 5474 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5474.cr` with specs in `spec/ara5474_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
