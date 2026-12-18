<p align="center"><img src="assets/demo.gif" alt="ARA 1589 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 1589 logo" width="120"></p>

# ARA 1589 — Cemetery and Memorial Planner

**Planeje jazigo, concessão, lápide e documentos da família — o que está garantido, o que falta e quanto custa.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara1589/actions/workflows/ci.yml/badge.svg)

## O que faz

O ARA 1589 é um agente local e privado (memorial garden plan). Você fornece uma lista JSON de itens — cada um com valor (USD), peso/prioridade, estado (secured / pending), sinal de atenção (needs a decision), deslocamento em dias e grupo — e ele calcula pontuação ponderada, totais, sinalizados, atrasados e observações concretas, como lacunas de alta prioridade. Tudo roda na sua máquina; a demo usa dados fictícios fixos (data de referência 2026-12-18).

- Trilingual interface EN (default) / PT / ES with selector and saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself
- TypeScript, standard library only, zero dependencies

## Interface

![ARA 1589](assets/print.png)

## Gráfico gerado pelo próprio código

![chart](assets/grafico.svg)

## Rodar localmente

```bash
./bin/ara1589 demo
./bin/ara1589 plan exemplo/documentos.json
./bin/ara1589 grafico assets/grafico.svg
./bin/ara1589 serve   # http://127.0.0.1:15890
make check
```

## Demo determinística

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

## Entrada de exemplo

`exemplo/documentos.json` — fictional, fixed data, fully offline.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara1589","porta":15890}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/plan` | analyze a JSON body in the example format |

## Testes

Os testes cobrem a pontuação central, o gráfico determinístico, a demo e a interface trilíngue (dicionários EN/PT/ES com as mesmas chaves, seletor de idioma e os três READMEs linkados).

```bash
make check
```

## Privacidade

Escuta somente em 127.0.0.1, sem rede externa, sem CDN, sem telemetria, só biblioteca padrão, zero dependências. Seus dados nunca saem da máquina.

## Limites honestos

Limites honestos: esta ferramenta só organiza as informações que você fornece. Não é aconselhamento jurídico e não substitui advogado, defensor público, tribunal, mediador, árbitro, órgão de defesa do consumidor, regulador funerário ou de cemitérios, nem qualquer outro profissional qualificado ou órgão oficial. Regras, taxas, direitos e prazos variam por lugar e mudam com o tempo — confirme tudo com a autoridade competente ou um profissional qualificado antes de agir.

## Licença

MIT © 2026 allyxzs
