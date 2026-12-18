<p align="center"><img src="assets/demo.gif" alt="ARA 1589 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 1589 logo" width="120"></p>

# ARA 1589 — Cemetery and Memorial Planner

**Planifique la parcela, la concesión, la lápida y los documentos familiares: qué está asegurado, qué falta y cuánto cuesta.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara1589/actions/workflows/ci.yml/badge.svg)

## Qué hace

ARA 1589 es un agente local y privado (memorial garden plan). Usted proporciona una lista JSON de elementos — cada uno con importe (USD), peso/prioridad, estado (secured / pending), marca de atención (needs a decision), desplazamiento en días y grupo — y calcula una puntuación ponderada, totales, marcados, vencidos y observaciones concretas, como lagunas de alta prioridad. Todo se ejecuta en su máquina; la demo usa datos ficticios fijos (fecha de referencia 2026-12-18).

- Trilingual interface EN (default) / PT / ES with selector and saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself
- TypeScript, standard library only, zero dependencies

## Interfaz

![ARA 1589](assets/print.png)

## Gráfico generado por el propio código

![chart](assets/grafico.svg)

## Ejecutar localmente

```bash
./bin/ara1589 demo
./bin/ara1589 plan exemplo/documentos.json
./bin/ara1589 grafico assets/grafico.svg
./bin/ara1589 serve   # http://127.0.0.1:15890
make check
```

## Demo determinista

```text
ARA 1589 — Cemetery and Memorial Planner (demo, 2026-12-18)
score 61/100 · items 8 · total 6975.00 USD · done 4/8 · flagged 2 · overdue 1
- Plot deed copy 0.00 USD secured
- Concession contract 4200.00 USD secured
- Memorial stone quote 1800.00 USD pending · needs a decision
- Engraving proof approval 250.00 USD pending
- Maintenance fund payment 600.00 USD secured
- Family authorization letters 0.00 USD pending
- Photo for the memorial 80.00 USD pending · needs a decision
- Burial permit copy 45.00 USD secured
insight: High-priority gap: Family authorization letters (pending).
insight: Overdue by 3 day(s): Family authorization letters.
insight: Needs a decision items: 2 of 8, 27% of the total USD.
insight: Partly ready; close the high-priority gaps first.
```

## Entrada de ejemplo

`exemplo/documentos.json` — fictional, fixed data, fully offline.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara1589","porta":15890}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/plan` | analyze a JSON body in the example format |

## Pruebas

Las pruebas cubren la puntuación central, el gráfico determinista, la demo y la interfaz trilingüe (diccionarios EN/PT/ES con las mismas claves, selector de idioma y los tres README enlazados).

```bash
make check
```

## Privacidad

Escucha solo en 127.0.0.1, sin red externa, sin CDN, sin telemetría, solo biblioteca estándar, cero dependencias. Sus datos nunca salen de la máquina.

## Límites honestos

Límites honestos: esta herramienta solo organiza la información que usted proporciona. No es asesoramiento legal y no sustituye a un abogado, defensor público, tribunal, mediador, árbitro, organismo de protección al consumidor, regulador funerario o de cementerios, ni a ningún otro profesional cualificado u organismo oficial. Las reglas, tarifas, derechos y plazos varían según el lugar y cambian con el tiempo: confirme todo con la autoridad competente o un profesional cualificado antes de actuar.

## Licencia

MIT © 2026 allyxzs
