#!/bin/sh
# start.sh PORT - start app.jar and verify GET /test returns "success"
PORT=$1
cd "$(dirname "$0")" || exit 1
if [ -f app.pid ] && kill -0 "$(cat app.pid)" 2>/dev/null; then
    echo "already running (PID $(cat app.pid))"
    exit 1
fi
nohup java -jar app.jar > app.log 2>&1 &
echo $! > app.pid
i=0
while [ $i -lt 30 ]; do
    RESULT=$(curl -s "http://localhost:$PORT/test")
    if [ "$RESULT" = "success" ]; then
        echo "started (PID $(cat app.pid)), GET /test -> success"
        exit 0
    fi
    i=$((i + 1))
    sleep 1
done
echo "FAILED: GET /test did not return success within 30s, see app.log"
exit 1
