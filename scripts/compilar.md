# compilar.md — Fase 2: Knowledge Compilation

Abra Claude Code na raiz do projeto (`whisper-knowledge-pipeline/`) e cole o prompt abaixo.

---

## Pré-requisito

A pasta `output/transcricoes/` deve ter ao menos 1 arquivo `.txt` gerado pelo Whisper.
Verificar: `ls output/transcricoes/`

---

## Prompt — Cole no Claude Code

```
Você vai compilar knowledge base a partir de transcrições de cursos.

**Fontes:** leia todos os arquivos .txt em `output/transcricoes/`
**Outputs:** escreva em `output/knowledge-raw/` e `output/knowledge-wiki/`

---

### FASE 2A — Raw por curso (output/knowledge-raw/)

Para cada arquivo em output/transcricoes/, crie um arquivo correspondente em
output/knowledge-raw/{nome-do-curso}.md com este formato exato:

---
source: {nome do arquivo de origem}
date: {data de hoje YYYY-MM-DD}
topic: {tema principal identificado}
duration: {estimativa de duração se identificável}
---

## Conceitos-chave
- Conceito: explicação curta

## Frameworks/Modelos apresentados
- Framework X: como funciona

## Citações importantes
> "Trecho relevante" — contexto

## Aplicação prática
- Como usar no dia a dia
---

Regras:
- Preservar verbatim nas citações (nunca parafrasear)
- Foco em conceitos acionáveis, não em resumo narrativo
- Se o curso for longo (>1h), dividir por módulo/seção

---

### FASE 2B — Wiki compilada (output/knowledge-wiki/)

Após processar todos os raw files, agrupe os conceitos por TEMA (não por curso)
e crie uma página por tema em output/knowledge-wiki/{tema-kebab}.md:

---
topic: {tema}
sources: [{curso A}, {curso B}]
last-compiled: {data de hoje YYYY-MM-DD}
---

# {Tema}

## Definição
{O que é, em 2-3 frases}

## Princípios-chave
1. ...

## Como aplicar
- Situação A → fazer X

## Conexões com outros temas
- Relaciona com [[outro-tema]] porque...

## Fontes
- {Curso A}, módulo X — conceito Y
---

Regras:
- Um tema = uma página wiki (não duplicar)
- Se o mesmo conceito aparece em 2+ cursos, consolidar numa entrada só
- Links entre temas usam [[wikilink]] style
- Ao final, atualizar output/knowledge-wiki/index.md com lista de todas as páginas criadas

---

### FASE 2C — Índice (output/knowledge-wiki/index.md)

Crie ou atualize output/knowledge-wiki/index.md:

---
last-compiled: {data}
total-sources: {N cursos}
total-pages: {N páginas wiki}
---

# Knowledge Wiki — Índice

## Por tema
- [[tema-1]] — descrição curta
- [[tema-2]] — descrição curta

## Por fonte
- {Curso A} → temas gerados: [[tema-1]], [[tema-3]]
```

---

## Após a compilação

Verificar:
- `ls output/knowledge-raw/` — 1 arquivo por curso/módulo
- `ls output/knowledge-wiki/` — 1 arquivo por tema + index.md
- `cat output/knowledge-wiki/index.md` — índice atualizado

Próximo passo: quando o `karpathy-mempalace-nexus` tiver MVP, os arquivos de
`output/knowledge-wiki/` migram para `nexus/wiki/cursos/` como namespace separado.
