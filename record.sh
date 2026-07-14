#!/bin/bash
ACTION="$1"
HIDE_CURSOR="$2"
CODEC="$3"
FRAMERATE="$4"
QUALITY="$5"
AUDIO="$6"
FORMAT="$7"
RESOLUTION="$8"
SAVE_DIR="$9"

# Fallback
[ -z "$SAVE_DIR" ] && SAVE_DIR="$HOME/Videos"
mkdir -p "$SAVE_DIR"

GIF_FLAG_FILE="/tmp/wf_recorder_gif_flag"

if [ "$ACTION" = "stop" ]; then
    REC_PID=$(pgrep -x wf-recorder)
    if [ -n "$REC_PID" ]; then
        kill -SIGINT "$REC_PID" 2>/dev/null
        wait "$REC_PID" 2>/dev/null
    fi

    if [ -f "$GIF_FLAG_FILE" ]; then
        IFS='|' read -r MP4_FILE GIF_FPS GIF_RES < "$GIF_FLAG_FILE"
        rm -f "$GIF_FLAG_FILE"
        if [ -f "$MP4_FILE" ]; then
            GIF_FILE="${MP4_FILE%.mp4}.gif"
            FILTER="fps=${GIF_FPS:-15}"
            if [ -n "$GIF_RES" ] && [ "$GIF_RES" != "native" ]; then
                W="${GIF_RES%x*}"; H="${GIF_RES#*x}"
                FILTER="${FILTER},scale=${W}:${H}:flags=lanczos"
            fi
            FILTER="${FILTER},split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse"
            ffmpeg -y -i "$MP4_FILE" -vf "$FILTER" "$GIF_FILE" 2>/dev/null
            rm -f "$MP4_FILE"
        fi
    fi
    exit 0
fi

# Build wf-recorder flags
FLAGS=()

[ "$HIDE_CURSOR" = "1" ] && FLAGS+=(--no-cursor)
[ -n "$CODEC" ] && [ "$FORMAT" != "gif" ] && FLAGS+=(-c "$CODEC")
[ -n "$FRAMERATE" ] && FLAGS+=(-r "$FRAMERATE")

if [ "$FORMAT" != "gif" ]; then
    case "$CODEC" in
        h264_vaapi|hevc_vaapi)
            case "$QUALITY" in low) FLAGS+=(-p qp=35);; medium) FLAGS+=(-p qp=25);; high) FLAGS+=(-p qp=15);; esac ;;
        *)
            case "$QUALITY" in low) FLAGS+=(-p crf=28);; medium) FLAGS+=(-p crf=23);; high) FLAGS+=(-p crf=18);; esac ;;
    esac
fi

[ "$AUDIO" = "1" ] && FLAGS+=(--audio-backend=pipewire -a)

if [ -n "$RESOLUTION" ] && [ "$RESOLUTION" != "native" ] && [ "$FORMAT" != "gif" ]; then
    W="${RESOLUTION%x*}"; H="${RESOLUTION#*x}"
    FLAGS+=(-F "scale=${W}:${H}")
fi

if [ "$ACTION" = "record-area" ]; then
    GEOM=$(slurp)
    [ -z "$GEOM" ] && exit 0
    FLAGS+=(-g "$GEOM")
fi

if [ "$FORMAT" = "gif" ]; then
    MP4_FILE="$SAVE_DIR/recording_$(date +%Y%m%d_%H%M%S).mp4"
    FLAGS+=(-f "$MP4_FILE")
    echo "${MP4_FILE}|${FRAMERATE}|${RESOLUTION}" > "$GIF_FLAG_FILE"
    wf-recorder "${FLAGS[@]}" &
    echo "$MP4_FILE"
else
    FILE="$SAVE_DIR/recording_$(date +%Y%m%d_%H%M%S).${FORMAT:-mp4}"
    FLAGS+=(-f "$FILE")
    wf-recorder "${FLAGS[@]}" &
    echo "$FILE"
fi
