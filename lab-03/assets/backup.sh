#!/usr/bin/env bash
set -euo pipefail

# Коди виходу:
# 0 - успіх або --help
# 1 - помилка параметрів
# 2 - джерело не існує
# 3 - помилка створення теки призначення
# 4 - помилка створення архіву

SOURCE=""
DEST=""
KEEP=5
DRY_RUN=false
LOG_FILE="backup.log"

log() {
    local msg="$1"
    local ts
    ts=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$ts] $msg"
    echo "[$ts] $msg" >> "$LOG_FILE"
}

show_help() {
    cat << EOF
Використання: $(basename "$0") --source <шлях> --dest <шлях> [ОПЦІЇ]

Обов'язкові параметри:
  --source <шлях>   Тека, яку архівуємо
  --dest <шлях>     Куди складати архіви

Опції:
  --keep <N>        Скільки останніх копій зберігати (типово 5)
  --dry-run         Показати дії, нічого не змінюючи
  --help            Довідка
EOF
    exit 0
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --help)
            show_help
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --source)
            [[ -z "${2:-}" ]] && { log "Помилка: --source вимагає шляху"; exit 1; }
            SOURCE="$2"
            shift 2
            ;;
        --dest)
            [[ -z "${2:-}" ]] && { log "Помилка: --dest вимагає шляху"; exit 1; }
            DEST="$2"
            shift 2
            ;;
        --keep)
            if [[ -z "${2:-}" ]] || ! [[ "$2" =~ ^[0-9]+$ ]] || [[ "$2" -lt 1 ]]; then
                log "Помилка: --keep має бути цілим додатним числом"; exit 1;
            fi
            KEEP="$2"
            shift 2
            ;;
        *)
            log "Помилка: невідомий параметр $1"; exit 1;
            ;;
    esac
done

if [[ -z "$SOURCE" ]] || [[ -z "$DEST" ]]; then
    log "Помилка: --source та --dest є обов'язковими"; exit 1;
fi

if [[ ! -d "$SOURCE" ]] || [[ ! -r "$SOURCE" ]]; then
    log "Помилка: тека-джерело не існує або недоступна: '$SOURCE'"; exit 2;
fi

if [[ "$DRY_RUN" == false ]]; then
    mkdir -p "$DEST" || { log "Помилка: не вдалося створити теку призначення"; exit 3; }
fi

SOURCE_NAME=$(basename "$SOURCE")
TIMESTAMP=$(date "+%Y-%m-%d-%H%M%S")
ARCHIVE_NAME="${SOURCE_NAME}-${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${DEST%/}/${ARCHIVE_NAME}"

if [[ "$DRY_RUN" == true ]]; then
    log "[DRY-RUN] Створення архіву: '$ARCHIVE_PATH' з '$SOURCE'"
else
    log "Створення архіву: '$ARCHIVE_PATH'"
    if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE")" "$SOURCE_NAME" 2>/dev/null; then
        ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
        log "Архів успішно створено: $ARCHIVE_NAME ($ARCHIVE_SIZE)"
    else
        log "Помилка утиліти tar"; exit 4;
    fi
fi

if [[ -d "$DEST" ]]; then
    mapfile -t BACKUPS < <(find "$DEST" -maxdepth 1 -name "${SOURCE_NAME}-*.tar.gz" -type f | sort)
    TOTAL=${#BACKUPS[@]}

    if [[ "$TOTAL" -gt "$KEEP" ]]; then
        EXCESS=$((TOTAL - KEEP))
        log "Ротація: знайдено $TOTAL копій, ліміт $KEEP. Видаляємо найстаріших: $EXCESS"

        for ((i=0; i<EXCESS; i++)); do
            TARGET="${BACKUPS[$i]}"
            if [[ "$DRY_RUN" == true ]]; then
                log "[DRY-RUN] Буде видалено: '$TARGET'"
            else
                rm -f "$TARGET"
                log "Видалено: '$TARGET'"
            fi
        done
    fi
fi

log "Завершено успішно"
exit 0
