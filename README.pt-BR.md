# Planejador de Passarelas e Desfiles · ARA 4890

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4890/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4890/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Planejador de Passarelas e Desfiles logo">

**Planejador local de passarelas e desfiles com metas, tarefas, prazos e lembretes no aparelho.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Planejador local de passarelas e desfiles com metas, tarefas, prazos e lembretes no aparelho. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Data de prova vira número semanal: peças restantes divididas pelas semanas de ateliê. Ajuste o ritmo, nunca o passar a ferro ou o descanso de mãos e olhos.
- Desfile é cronometragem com roupa: ensaie trocas rápidas nos bastidores, numere cada look e deixe o kit de reparo onde a camareira alcança no escuro.
- Progresso é informação, não pressão: uma semana de costura mais lenta é dado para o plano, e o descanso de mãos e olhos vem antes da pressa para a prova.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu guarda-roupa, suas medidas corporais ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:48900> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Planos de desfile planejadas** = `36.0`
- **Já feito** = `9.0`
- **Feito por semana** = `1.0`
- **Semanas do plano** = `9.0`

Saídas:

- **Falta fazer**: `27.0`
- **Necessário por semana**: `3.0`
- **Projeção no prazo**: `18.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara4890 demo
Runways & Shows Planner
{"agent": "ara4890", "name": "Runways & Shows Planner", "inputs": [36.0, 9.0, 1.0, 9.0], "result": [27.0, 3.0, 18.0, 25.0]}
$ ./bin/ara4890 calculate 36.0 9.0 1.0 9.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara4890","port":48900}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seu guarda-roupa e suas medidas corporais nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho, e medidas corporais ficam só neste aparelho. Respeite direitos autorais de moldes e desenhos; use moldes comerciais sob a licença deles. Desfile é cronometragem com roupa: ensaie trocas rápidas nos bastidores, numere cada look e deixe o kit de reparo onde a camareira alcança no escuro.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (48xx · Moda, Têxtil & Vestuário).
