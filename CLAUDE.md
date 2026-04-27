# Whisper Knowledge Pipeline

## O que é este projeto

Pipeline local e gratuito para transformar **vídeos/áudios de cursos** em **knowledge base compilada**.

Duas fases:
1. **Whisper** — transcreve áudio/vídeo → texto (local, gratuito, offline)
2. **Knowledge Compilation** — destila transcrições brutas → wiki curada (método Andrej Karpathy)

## Setup da máquina

**Mac:** MacBook Pro 14", 2023, Apple M2 Pro, 16GB RAM, macOS Tahoe 26.4

**Modelo Whisper recomendado:** `medium` (qualidade excelente em PT-BR, ~5GB RAM, ~4-6h para 10h de áudio)

## Estrutura

```
whisper-knowledge-pipeline/
├── CLAUDE.md              ← este arquivo
├── scripts/
│   └── transcrever.sh     ← script batch para rodar Whisper
├── input/                 ← colocar vídeos/áudios dos cursos aqui
├── output/
│   ├── transcricoes/      ← saída do Whisper (texto bruto)
│   ├── knowledge-raw/     ← conceitos extraídos por curso (fase 2a)
│   └── knowledge-wiki/    ← wiki compilada e curada (fase 2b)
└── README.md              ← instruções de uso
```

## Como usar

### Fase 1 — Transcrição (Whisper)

```bash
# 1. Instalar dependências (1 vez)
brew install ffmpeg python@3.12
pip3 install openai-whisper

# 2. Colocar vídeos/áudios na pasta input/

# 3. Rodar o script
./scripts/transcrever.sh

# 4. Resultado em output/transcricoes/
```

### Fase 2 — Knowledge Compilation (com Claude)

Após ter as transcrições, pedir ao Claude:

```
Leia as transcrições em output/transcricoes/ e compile em knowledge wiki:

1. Para cada curso/módulo → extraia conceitos-chave em output/knowledge-raw/
2. Depois compile todos os raw em output/knowledge-wiki/ agrupando por tema
3. Use o formato Karpathy: conceito + contexto + conexões + aplicação prática
```

## Método Karpathy de Knowledge Compilation

Referência: Andrej Karpathy "LLM Knowledge Bases" pattern.

O pipeline segue o compounding loop:

```
Transcrição bruta (Whisper)
  → knowledge-raw/ (conceitos extraídos por curso)
  → knowledge-wiki/ (compilação curada por tema)
  → Próxima sessão começa mais informada
```

### Formato de cada raw file

```markdown
---
source: {nome do curso/vídeo}
date: {YYYY-MM-DD}
topic: {tema principal}
duration: {duração do vídeo}
---

## Conceitos-chave
- Conceito 1: explicação
- Conceito 2: explicação

## Frameworks/Modelos apresentados
- Framework X: como funciona

## Citações importantes
> "Frase exata do instrutor" — contexto

## Aplicação prática
- Como usar conceito X no dia a dia
```

### Formato da wiki compilada

```markdown
---
topic: {tema}
sources: [curso A, curso B, ...]
last-compiled: {YYYY-MM-DD}
---

# {Tema}

## Definição
{O que é, em 2-3 frases}

## Princípios-chave
1. ...
2. ...

## Como aplicar
- Situação A → fazer X
- Situação B → fazer Y

## Conexões com outros temas
- Relaciona com [[outro-tema]] porque...

## Fontes
- Curso A, módulo X (conceito Y)
- Curso B, aula Z (framework W)
```

## Contexto de negócio

Este pipeline serve o projeto **AI Agency Venture** (Sttan + sócia):
- Os cursos contêm conhecimento sobre IA, processos, gestão
- A wiki compilada alimenta tanto a educação (pilar 3) quanto o serviço (pilar 1)
- Conceito: "além da ferramenta → mentalidade de processos e gestão de excelência"
- Sandbox completo em: `D:/Projetos/03 Sandbox/ai-agency-venture/`

## Conexão com Karpathy-MemPalace Nexus

Este pipeline é o **input feeder** do projeto `karpathy-mempalace-nexus/`.

```
WHISPER PIPELINE (este projeto)          KARPATHY-MEMPALACE NEXUS
──────────────────────────────          ─────────────────────────
Vídeos/áudios de cursos                 Sistema de conhecimento autoral
    ↓                                       ↑
output/transcricoes/                    Drawers (verbatim) ← transcrições brutas
    ↓                                       ↑
output/knowledge-raw/                   Wiki pages (compilado) ← conceitos extraídos
    ↓                                       ↑
output/knowledge-wiki/  ──────────────→ Alimenta o Nexus
```

### Papel no ecossistema

| Projeto | Papel | Relação |
|---------|-------|---------|
| `whisper-knowledge-pipeline/` | **Produção de matéria-prima** — transcreve e extrai conceitos | Este projeto |
| `karpathy-mempalace-nexus/` | **Sistema de conhecimento** — armazena verbatim + compila wiki | Consumidor |
| `ai-agency-venture/` | **Aplicação de negócio** — usa knowledge para serviço + educação | Beneficiário |

### Validação científica

Os cursos transcritos são o **primeiro corpus real** para validar as 6 conexões nexialistas:

1. **Anti-RAG Convergente** — organizar ANTES do query, não durante
2. **Gap de Compilação** — verbatim preservado (drawers) + wiki compilada (pages)
3. **Estrutura como Retrieval** — hierarquia navegável > busca vetorial
4. **Health/Integrity Cruzado** — lint cruzando transcrição original vs. compilação
5. **Isomorfismo de 3 Camadas** — storage (transcricoes) → organization (raw) → navigation (wiki)
6. **Compounding Loop** — cada curso transcrito enriquece ambas camadas

**Objetivo final:** validar a técnica com dados reais → publicar como artigo científico + livro.

### Formato de saída alinhado ao Nexus

As transcrições em `output/transcricoes/` equivalem a **Drawers** (verbatim, nunca sumarizado).
Os conceitos em `output/knowledge-raw/` equivalem a **Rooms** (tópico específico).
A wiki em `output/knowledge-wiki/` equivale ao **Wiki pages** (compilado, navegável).

Quando o Nexus tiver seu MVP implementado, migrar o output deste pipeline para dentro do Nexus.

## Regras

- Whisper roda 100% local — zero custo, zero API
- Nunca commitar vídeos originais (são grandes demais)
- Transcrições e knowledge podem ser commitados
- Se a qualidade do `medium` não satisfizer, subir para `large-v3` (usa ~10GB RAM)
- **Preservar transcrições verbatim** — NUNCA deletar output/transcricoes/ após compilar (princípio Nexus #1: "nada se perde")
