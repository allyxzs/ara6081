# Planejador de História e Patrimônio Urbano · ARA 6081

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6081/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6081/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Planejador de História e Patrimônio Urbano logo">

**Roteiro de prédios históricos da cidade.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Roteiro de prédios históricos da cidade. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Agrupe os prédios por rua e sombra, não só pela fama: um circuito a pé vence uma lista espalhada.
- Anote horários e respeite moradores e regras do patrimônio em cada parada.
- Progresso é informação, não pressão: uma semana de cidade mais lenta é dado para o plano, e a vida real dita o ritmo antes de qualquer prazo.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seus vizinhos, sua casa ou você é enviado a lugar nenhum.

![Captura de tela](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60810> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Prédios históricos no meu roteiro** = `36.0`
- **Já visitados** = `9.0`
- **Prédios por passeio** = `3.0`
- **Passeios planejados** = `6.0`

Saídas:

- **Falta visitar**: `27.0`
- **Necessário por passeio**: `4.5`
- **Projeção de visitados**: `27.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara6081 demo
Urban History & Heritage Planner
{"agent": "ara6081", "name": "Urban History & Heritage Planner", "inputs": [36.0, 9.0, 3.0, 6.0], "result": [27.0, 4.5, 27.0, 25.0]}
$ ./bin/ara6081 calculate 36.0 9.0 3.0 6.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6081","port":60810}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só a `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os testes fixam os três nos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Respeite o patrimônio, as regras locais e as autorizações; em multidão ou emergência, siga as autoridades locais e ligue para os serviços de emergência. Anote horários e respeite moradores e regras do patrimônio em cada parada.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
