# Whisper Knowledge Pipeline

Pipeline gratuito e local para transformar cursos em vídeo/áudio em knowledge base curada.

## Quick Start (Mac)

### 1. Instalar (1 vez)

```bash
brew install ffmpeg python@3.12
pip3 install openai-whisper
```

### 2. Colocar vídeos na pasta `input/`

```bash
# Copiar vídeos dos cursos para cá
cp ~/Downloads/curso-modulo-*.mp4 input/
```

### 3. Transcrever

```bash
chmod +x scripts/transcrever.sh
./scripts/transcrever.sh
```

Para rodar em background (fechar terminal sem matar):

```bash
nohup ./scripts/transcrever.sh > whisper-log.txt 2>&1 &

# Ver progresso:
tail -f whisper-log.txt
```

### 4. Compilar knowledge (com Claude)

Após transcrição, abrir Claude Code nesta pasta e pedir:

> "Leia as transcrições em output/transcricoes/ e compile knowledge wiki em output/knowledge-wiki/"

## Estrutura

```
input/               ← vídeos/áudios dos cursos
output/
├── transcricoes/    ← texto bruto (Whisper)
├── knowledge-raw/   ← conceitos por curso
└── knowledge-wiki/  ← wiki curada por tema
scripts/
└── transcrever.sh   ← script de transcrição batch
```

## Specs

- **Custo:** R$ 0 (roda local)
- **Modelo:** Whisper medium (5GB RAM)
- **Velocidade:** ~10h de vídeo em ~4-6h no M2 Pro
- **Formatos:** mp3, mp4, m4a, wav, ogg, webm, mkv, avi, mov
