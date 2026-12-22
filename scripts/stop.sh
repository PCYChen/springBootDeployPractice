#!/bin/sh
# stop.sh PORT - stop app.jar and verify GET /test no longer responds
PORT=$1
cd "$(dirname "$0")" || exit 1
if [ ! -f app.pid ]; then
    echo "not running (no app.pid)"
    exit 1
fi
PID=$(cat app.pid)
kill "$PID" 2>/dev/null
i=0
while [ $i -lt 15 ]; do
    if ! kill -0 "$PID" 2>/dev/null; then
        rm -f app.pid
        RESULT=$(curl -s --max-time 2 "http://localhost:$PORT/test")
        if [ "$RESULT" = "success" ]; then
            echo "FAILED: PID $PID stopped but GET /test still returns success"
            exit 1
        fi
        echo "stopped (PID $PID), GET /test no longer responds"
        exit 0
    fi
    i=$((i + 1))
    sleep 1
done
echo "FAILED: PID $PID still running after 15s"
exit 1
