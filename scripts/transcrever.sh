#!/bin/bash
# =============================================================
# transcrever.sh — Whisper Batch Transcriber
# Mac M2 Pro 16GB — Modelo: medium — Idioma: pt
#
# Uso:
#   ./scripts/transcrever.sh                    # usa pasta input/ padrão
#   ./scripts/transcrever.sh /outra/pasta       # usa pasta customizada
#
# Para rodar em background (fechar terminal sem matar):
#   nohup ./scripts/transcrever.sh > whisper-log.txt 2>&1 &
# =============================================================

set -euo pipefail

# Config
MODEL="${WHISPER_MODEL:-medium}"
LANGUAGE="pt"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
INPUT_DIR="${1:-$PROJECT_DIR/input}"
OUTPUT_DIR="$PROJECT_DIR/output/transcricoes"

# Criar output se não existir
mkdir -p "$OUTPUT_DIR"

echo "==========================================="
echo " Whisper Batch Transcriber"
echo "==========================================="
echo " Modelo:  $MODEL"
echo " Idioma:  $LANGUAGE"
echo " Input:   $INPUT_DIR"
echo " Output:  $OUTPUT_DIR"
echo " Início:  $(date '+%Y-%m-%d %H:%M:%S')"
echo "==========================================="
echo ""

# Formatos suportados
FORMATS=( "*.mp3" "*.mp4" "*.m4a" "*.wav" "*.ogg" "*.webm" "*.mkv" "*.avi" "*.mov" "*.flac" "*.aac" )

# Coletar arquivos
FILES=()
for fmt in "${FORMATS[@]}"; do
    while IFS= read -r -d '' file; do
        FILES+=("$file")
    done < <(find "$INPUT_DIR" -maxdepth 2 -type f -iname "$fmt" -print0 2>/dev/null)
done

# Ordenar
IFS=$'\n' FILES=($(sort <<<"${FILES[*]}")); unset IFS

TOTAL=${#FILES[@]}

if [ "$TOTAL" -eq 0 ]; then
    echo "Nenhum arquivo de áudio/vídeo encontrado em: $INPUT_DIR"
    echo "Formatos aceitos: mp3, mp4, m4a, wav, ogg, webm, mkv, avi, mov, flac, aac"
    exit 1
fi

echo "Encontrados: $TOTAL arquivos"
echo ""

# Processar cada arquivo
COUNT=0
FAILED=0
for FILE in "${FILES[@]}"; do
    COUNT=$((COUNT + 1))
    BASENAME=$(basename "$FILE")

    echo "-------------------------------------------"
    echo "[$COUNT/$TOTAL] $BASENAME"
    echo "Início: $(date '+%H:%M:%S')"

    if whisper "$FILE" \
        --model "$MODEL" \
        --language "$LANGUAGE" \
        --output_format txt \
        --output_dir "$OUTPUT_DIR" \
        2>&1; then
        echo "OK — $(date '+%H:%M:%S')"
    else
        echo "FALHOU — $BASENAME"
        FAILED=$((FAILED + 1))
    fi

    echo ""
done

echo "==========================================="
echo " CONCLUÍDO"
echo " Total:    $TOTAL arquivos"
echo " Sucesso:  $((TOTAL - FAILED))"
echo " Falhas:   $FAILED"
echo " Fim:      $(date '+%Y-%m-%d %H:%M:%S')"
echo " Output:   $OUTPUT_DIR"
echo "==========================================="
